# Split free-tier deployment verification

## Readiness checklist

- [x] **TiDB Cloud Serverless migrations:** TiDB is unblocked for fresh, empty service schemas using the opt-in TiDB migration tree and enabled global CHECK constraints. Original MySQL migrations and local Compose defaults are unchanged; the first live TiDB startup remains the deployment smoke check.
- [x] **Gateway rendering and syntax:** local and cloud values passed the official Nginx image `envsubst` with only template variables expanded; Nginx variables remain intact. `nginx -t` passed both renders. HTTPS SNI is enabled; local and cloud OPTIONS checks returned 204 with their allowed origins and expected CORS headers, while `/gateway/health` returned 200 without an upstream.
- [x] **Angular Pages build:** `npm ci` succeeded. `npm run build` exited 0 with and without `API_BASE_URL`; the cloud URL is embedded when set, the unset build uses relative API paths, and `_redirects` is at `dist/frontend/browser/_redirects`.

## TiDB and Flyway audit

The 50 source migrations are grouped as customer (V1–V16), product (V1–V10), and FD (V1–V24). Each of the three service Dockerfiles copies both `service-migration` and `tidb-migration` into the build workspace. Each service POM packages only its own original sequence flat under `db/service-migration` and its own TiDB sequence flat under `db/tidb-migration`, so identical migration version numbers from other services cannot be discovered.

### Opt-in TiDB migration override

**Stored-procedure cleanup:** the original MySQL files below create and call `remove_redundant_audit_columns()`, which TiDB Cloud does not support ([TiDB Cloud MySQL compatibility](https://docs.pingcap.com/tidbcloud/mysql-compatibility/)). The parallel TiDB copies replace those calls with guarded `ALTER TABLE ... DROP COLUMN IF EXISTS` statements for the audit columns restored by the preceding migration:

| Migration | Create statement | Call statement |
|---|---:|---:|
| `customer/V6__remove_redundant_audit_columns.sql` | line 4 | line 35 |
| `product/V8__remove_redundant_audit_columns.sql` | line 4 | line 35 |
| `fd/V11__remove_redundant_audit_columns.sql` | line 4 | line 35 |

In the TiDB copy, each procedure and call is replaced by direct guarded `ALTER TABLE ... DROP COLUMN IF EXISTS` statements for that service's audit columns. These statements keep the cleanup safe if a listed column is absent ([TiDB `ALTER TABLE` syntax](https://docs.pingcap.com/tidb/stable/sql-statement-alter-table/)). The original MySQL procedure migrations remain byte-for-byte unchanged.

**Collation declarations:** the original MySQL files below use `utf8mb4_0900_as_cs`, which is absent from TiDB Cloud's [supported `utf8mb4` collation list](https://docs.pingcap.com/tidbcloud/character-set-and-collation/). All 66 occurrences in the TiDB migration copy use `utf8mb4_bin`, preserving the case-sensitive comparison intent.

| File | Exact lines containing `utf8mb4_0900_as_cs` |
|---|---|
| `customer/V1__initial_schema.sql` | 30, 53, 67, 82, 97, 108, 129, 145, 163, 182, 202, 221, 238, 254, 276 |
| `customer/V2__identity_security_admin.sql` | 14, 24 |
| `customer/V10__verified_email_registry.sql` | 2, 5 |
| `customer/V16__password_reset_otps.sql` | 12 |
| `product/V1__initial_schema.sql` | 35, 50, 73, 89, 102, 121, 137, 156, 173, 191, 205, 219, 235, 255, 273, 291, 305 |
| `product/V2__product_localization_and_fd_rule.sql` | 12 |
| `fd/V1__initial_schema.sql` | 49, 68, 84, 106, 121, 137, 153, 169, 187, 205, 215, 232, 253, 270, 286, 303, 322, 338, 355, 369, 384, 397 |
| `fd/V2__product_terms_reference.sql` | 12, 28 |
| `fd/V13__shared_ledger.sql` | 2, 6 |
| `fd/V23__deposit_account_types_products_and_audit.sql` | 25 |
| `fd/V24__savings_interest_and_current_ledger.sql` | 13 |

**Flyway checksum handling:** the original MySQL migration files and their recorded checksums remain unchanged. The three service POMs package their own TiDB folder at `db/tidb-migration`, so the exact override is `SPRING_FLYWAY_LOCATIONS=classpath:db/tidb-migration` for identity/customer, product, and FD/account. The default Flyway location remains `classpath:db/service-migration`; each service JAR contains only its own sequence at that location. Use this override with fresh, empty TiDB service databases; do not point an existing schema with MySQL migration history at the altered TiDB copies or use `flyway repair` to conceal checksum differences.

### Other audited SQL behavior

- No `GET_LOCK`/`RELEASE_LOCK`, triggers, functions, events, MyISAM/other unsupported engines, FULLTEXT indexes, spatial types/indexes, `SELECT ... FOR UPDATE`, or `LOCK IN SHARE MODE` occur in the 50 migration files.
- All explicit table engines are InnoDB. TiDB accepts the option and uses its own storage implementation.
- `AUTO_INCREMENT` is supported. TiDB may allocate IDs in batches, so values can have gaps and need not be sequential across TiDB servers; the service uses generated IDs as opaque keys ([TiDB AUTO_INCREMENT behavior](https://docs.pingcap.com/tidbcloud/auto-increment/)).
- `CHECK` constraints are present in customer, product, and FD schemas. TiDB Cloud defaults `tidb_enable_check_constraint` to `OFF`; enable it once at cluster/global scope before migrations with `SET GLOBAL tidb_enable_check_constraint = ON;`, then verify `SELECT @@GLOBAL.tidb_enable_check_constraint;` ([TiDB CHECK constraints](https://docs.pingcap.com/tidbcloud/constraints/)). This variable is GLOBAL-only, so do not add `sessionVariables=tidb_enable_check_constraint=ON` to Connector/J: `sessionVariables` issues a session-scoped `SET`, which TiDB rejects for a GLOBAL-only variable.
- FD `V7__loan_forex_requests.sql`, `V8__request_product_names.sql`, `V18__loan_disbursement_accounting.sql`, and `V19__forex_amount_fee_precision.sql` were inspected. Their standard `AUTO_INCREMENT`, foreign-key, `CHECK`, `INSERT IGNORE`, and `DECIMAL` precision DDL is supported; V18's `ALTER TABLE ... DROP CHECK` syntax is supported. `CHECK` enforcement still requires the setting above.
- `PREPARE`/`EXECUTE` statements in audit-column restoration and empty-version cleanup migrations are non-parameterized DDL, supported by current TiDB. Foreign keys are supported from TiDB v6.6 and GA from v8.5; `UUID()` defaults are supported by current TiDB ([TiDB foreign keys](https://docs.pingcap.com/tidbcloud/foreign-key/), [TiDB default values](https://docs.pingcap.com/tidbcloud/data-type-default-values/)).
- Application services also use `SELECT ... FOR UPDATE` (for example, `fd-account-service` lifecycle and posting services). TiDB Cloud's transaction mode defaults to pessimistic, so no JDBC lock-mode parameter is needed. Check the deployed cluster's `@@tidb_txn_mode` if row-lock behavior is relied on ([TiDB pessimistic transactions](https://docs.pingcap.com/tidbcloud/pessimistic-transaction/)).

The root `01_moneypal_customer.sql`, `02_moneypal_product.sql`, and `03_moneypal_fd.sql` files are manual Workbench schema scripts, not Flyway migrations and are not packaged by the service POMs. They include `CREATE DATABASE`/`USE`, are marked not to combine with Flyway, and do not contain the later service migrations. Use three empty databases and let each service run its own Flyway location. `baseline-on-migrate` defaults to `false`; setting the service baseline flag to `true` with `baseline-version: 1` would mark V1 as already applied and skip it, which is unsafe for these stale manual schemas.

### TiDB Cloud variables

Set these on each Spring service. Use the TiDB-provided endpoint, username, and password; create separate databases for service isolation.

| Service | `SPRING_DATASOURCE_URL` | `SPRING_FLYWAY_LOCATIONS` |
|---|---|---|
| Identity/customer | `jdbc:mysql://<tidb-host>:4000/moneypal_customer?useSSL=true&requireSSL=true` | `SPRING_FLYWAY_LOCATIONS=classpath:db/tidb-migration` |
| Product | `jdbc:mysql://<tidb-host>:4000/moneypal_product?useSSL=true&requireSSL=true` | `SPRING_FLYWAY_LOCATIONS=classpath:db/tidb-migration` |
| FD/account | `jdbc:mysql://<tidb-host>:4000/moneypal_fd?useSSL=true&requireSSL=true` | `SPRING_FLYWAY_LOCATIONS=classpath:db/tidb-migration` |

The JDBC URL includes `useSSL=true&requireSSL=true`. `sessionVariables=tidb_enable_check_constraint=ON` is intentionally omitted: TiDB exposes this variable at GLOBAL scope only, while Connector/J `sessionVariables` sends a session-scoped `SET`, which TiDB rejects. Run `SET GLOBAL tidb_enable_check_constraint = ON;` in TiDB Cloud before Flyway starts, then verify `SELECT @@GLOBAL.tidb_enable_check_constraint;` returns `1` ([TiDB system variables](https://docs.pingcap.com/tidbcloud/system-variables/), [Connector/J `sessionVariables`](https://dev.mysql.com/doc/connector-j/en/connector-j-connp-props-session.html)).

Also set `SPRING_DATASOURCE_USERNAME` and `SPRING_DATASOURCE_PASSWORD` on all three services. Use the same `JWT_SECRET` on all three services so they validate the same tokens. Identity/customer additionally needs `MFA_ENCRYPTION_KEY`; `MPIN_PEPPER` is optional. Do not set `CUSTOMER_FLYWAY_BASELINE`, `PRODUCT_FLYWAY_BASELINE`, or `FD_FLYWAY_BASELINE` to `true` for a fresh database.

## Aiven Kafka variables

Set on each service that publishes or consumes events:

```text
KAFKA_ENABLED=true
SPRING_KAFKA_BOOTSTRAP_SERVERS=<aiven-host>:<aiven-port>
SPRING_KAFKA_SECURITY_PROTOCOL=SASL_SSL
SPRING_KAFKA_SASL_MECHANISM=PLAIN
SPRING_KAFKA_SASL_JAAS_CONFIG=org.apache.kafka.common.security.plain.PlainLoginModule required username="<aiven-username>" password="<aiven-password>";
SPRING_KAFKA_SSL_ENDPOINT_IDENTIFICATION_ALGORITHM=https
```

Only if Aiven requires a custom certificate, also set `KAFKA_TRUSTSTORE_B64` and/or `KAFKA_KEYSTORE_B64`, the corresponding `SPRING_KAFKA_SSL_TRUSTSTORE_LOCATION=/tmp/kafka.truststore.jks` or `SPRING_KAFKA_SSL_KEYSTORE_LOCATION=/tmp/kafka.keystore.p12`, and the relevant password variables.

## Render/Koyeb gateway variables

Deploy `services/api-gateway` from the repository root. Set:

```text
PORT=10000
IDENTITY_SERVICE_URL=https://banking-identity.onrender.com
PRODUCT_SERVICE_URL=https://banking-product.onrender.com
FD_SERVICE_URL=https://banking-fd.onrender.com
FRONTEND_ALLOWED_ORIGINS=https://msabanking.pages.dev
```

The platform-provided `PORT` takes precedence; the Docker image default remains 8080. The official Nginx image derives `NGINX_LOCAL_RESOLVERS` from the container's `/etc/resolv.conf` so dynamic upstream DNS works in both Compose and hosted containers ([official resolver entrypoint](https://github.com/nginx/docker-nginx/blob/master/entrypoint/15-local-resolvers.envsh)). HTTPS proxying enables `proxy_ssl_server_name on;` and uses the upstream hostname for SNI. Route `proxy_pass` directives use backend variables without a URI suffix or trailing slash, preserving the incoming request URI ([Nginx proxy module](https://nginx.org/en/docs/http/ngx_http_proxy_module.html)). The server-level `if` handles OPTIONS with 204; the CORS headers allow the configured Cloudflare Pages origin and were confirmed by a live preflight request. `/gateway/health` returns `{"status":"UP"}` directly and is independent of service availability. The Docker health check follows `$PORT`.

For the local Compose setup, the gateway image defaults to port 8080, the existing Docker service hostnames, and `http://localhost:4200`. `docker-compose.yml` defaults were not changed.

## Cloudflare Pages variables

Set:

```text
API_BASE_URL=https://banking-gateway.onrender.com
```

- Build command: `npm run build`
- Build output directory: `dist/frontend/browser`

The build script injects `API_BASE_URL` into the production Angular define. If unset, the production bundle uses relative API paths. `FRONTEND/public/_redirects` is copied by the Angular `public` asset rule to the output root and contains `/* /index.html 200` for SPA route fallback.

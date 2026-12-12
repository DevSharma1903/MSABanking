-- V15: Add effective-date support to replicated FD product rate schedules
-- Allows rate schedules to specify effective start and end dates.
-- Existing rows default to NULL (treated as open-ended / always effective) ensuring full backward compatibility.

CREATE TABLE fd_product_rate_ref_new (
    rate_ref_id BIGINT NOT NULL AUTO_INCREMENT,
    product_id BIGINT NOT NULL,
    currency_id BIGINT NOT NULL,
    minimum_tenure_months INT NOT NULL,
    maximum_tenure_months INT NOT NULL,
    annual_rate DECIMAL(9,4) NOT NULL,
    compounding_basis VARCHAR(30),
    payout_frequency VARCHAR(30),
    source_version BIGINT NOT NULL,
    effective_from DATE NULL,
    effective_to DATE NULL,
    PRIMARY KEY (rate_ref_id),
    CONSTRAINT fk_fd_product_rate_product_new FOREIGN KEY (product_id) REFERENCES fd_product_ref(fpr_product_id),
    CONSTRAINT fk_fd_product_rate_currency_new FOREIGN KEY (currency_id) REFERENCES fd_currency_ref(fcr_currency_id),
    CONSTRAINT ck_fd_product_rate_tenure_new CHECK (minimum_tenure_months > 0 AND maximum_tenure_months >= minimum_tenure_months),
    CONSTRAINT ck_fd_product_rate_nonnegative_new CHECK (annual_rate >= 0),
    INDEX idx_fd_product_rate_lookup (product_id, currency_id, minimum_tenure_months, maximum_tenure_months)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

INSERT INTO fd_product_rate_ref_new (
    product_id, currency_id, minimum_tenure_months, maximum_tenure_months,
    annual_rate, compounding_basis, payout_frequency, source_version
)
SELECT
    product_id, currency_id, minimum_tenure_months, maximum_tenure_months,
    annual_rate, compounding_basis, payout_frequency, source_version
FROM fd_product_rate_ref;

DROP TABLE fd_product_rate_ref;
RENAME TABLE fd_product_rate_ref_new TO fd_product_rate_ref;

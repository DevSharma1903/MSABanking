# syntax=docker/dockerfile:1.7
FROM maven:3.9.9-eclipse-temurin-17 AS build
WORKDIR /workspace/services/identity-customer-service
COPY services/identity-customer-service/pom.xml ./pom.xml
COPY services/identity-customer-service/src ./src
COPY BACKEND/src/main/resources/db/service-migration /workspace/BACKEND/src/main/resources/db/service-migration
COPY BACKEND/src/main/resources/db/tidb-migration /workspace/BACKEND/src/main/resources/db/tidb-migration
RUN --mount=type=secret,id=norton-root-ca,target=/run/secrets/norton-root.cer,required=false \
    if [ -s /run/secrets/norton-root.cer ]; then \
      keytool -importcert -noprompt -trustcacerts -alias norton-webmail-shield-root \
        -file /run/secrets/norton-root.cer -cacerts -storepass changeit; \
    fi && \
    mvn -B -DskipTests package

FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /workspace/services/identity-customer-service/target/identity-customer-service-0.1.0-SNAPSHOT.jar /app/app.jar
ENV JAVA_TOOL_OPTIONS="-Xmx256m -Xms128m -XX:+UseSerialGC -XX:MaxMetaspaceSize=96m"
EXPOSE 8081
ENTRYPOINT ["sh", "-c", "[ -z \"$KAFKA_TRUSTSTORE_B64\" ] || printf %s \"$KAFKA_TRUSTSTORE_B64\" | base64 -d > /tmp/kafka.truststore.jks; [ -z \"$KAFKA_KEYSTORE_B64\" ] || printf %s \"$KAFKA_KEYSTORE_B64\" | base64 -d > /tmp/kafka.keystore.p12; exec java -jar /app/app.jar"]

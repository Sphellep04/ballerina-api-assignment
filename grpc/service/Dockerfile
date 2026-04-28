FROM ballerina/ballerina:2201.9.3

WORKDIR /app

COPY Ballerina.toml Dependencies.toml ./
COPY *.bal ./

RUN bal build

EXPOSE 9090

CMD ["java", "-jar", "target/bin/service.jar"]

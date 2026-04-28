FROM ballerina/ballerina:2201.10.1

WORKDIR /app

COPY Ballerina.toml Dependencies.toml ./
COPY *.bal ./

RUN bal build

CMD ["java", "-jar", "target/bin/international.jar"]

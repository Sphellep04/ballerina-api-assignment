import ballerinax/mysql;
import ballerinax/mysql.driver as _;

configurable string dbHost = "localhost";
configurable int dbPort = 3306;
configurable string dbUser = "admin";
configurable string dbPassword = "password";
configurable string dbName = "OnlineShoppingService";

final mysql:Client db = check new (
    host = dbHost,
    user = dbUser,
    password = dbPassword,
    port = dbPort,
    database = dbName
);

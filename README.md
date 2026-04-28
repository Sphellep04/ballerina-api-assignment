# Ballerina Distributed Systems Project

A standalone multi-service project demonstrating three distributed communication patterns built with the **Ballerina** language.

## Group Members

- Simeon Tuyoleni (222129298)
- Shapopi Phellep (220088934)
- Lorraine Mwoyounotsva (222119578)
- Simeon T. Shileka (218053444)
- Raimiaeo C. Dausab (214063151)
- Erastus Shindinge (222044438)

---

## Services

### 1. REST API — Programme Management (`rest_api/`)

HTTP service on **port 3000** backed by MySQL (`programdb`).

| Method | Endpoint | Description |
| ------ | -------- | ----------- |
| GET | `/api/review_due` | Programmes due for review |
| GET | `/api/faculty_programme/{faculty}` | Programmes by faculty |
| GET | `/api/get_programmes_in_unit/{unit}` | Programmes by faculty or department |
| POST | `/api/add_programme` | Add a new programme |
| PUT | `/api/update_programme/{programme_code}` | Update programme fields |
| DELETE | `/api/delete_programme/{programme_code}` | Delete a programme |

### 2. gRPC Service — Online Shopping (`grpc/`)

gRPC service on **port 9090** backed by MySQL (`OnlineShoppingService`).

| RPC | Description |
| --- | ----------- |
| `addProduct` | Add product to inventory |
| `updateProduct` | Update product details |
| `removeProduct` | Remove product by SKU |
| `listAvailableProducts` | List all products |
| `searchProduct` | Find product by SKU |
| `addToCart` | Add item to a user's cart |
| `placeOrder` | Place order from cart |
| `createUsers` | Bulk create users (client streaming) |

### 3. Kafka Logistics (`kafka/`)

Event-driven delivery system using Kafka topics and MongoDB for tracking.

| Service | Consumes | Produces |
| ------- | -------- | -------- |
| `logistics` | `delivery-requests`, `tracking-requests`, `delivery-confirmations` | `standard-delivery`, `express-delivery`, `international-delivery` |
| `standard` | `standard-delivery` | `delivery-confirmations` (2-day ETA) |
| `express` | `express-delivery` | `delivery-confirmations` (1-day ETA) |
| `international` | `international-delivery` | `delivery-confirmations` (5-day ETA) |

---

## Running the Project

### Option A — Docker (recommended, runs everything)

**Prerequisites:** [Docker Desktop](https://www.docker.com/products/docker-desktop/)

```bash
# From the project root
docker compose up --build
```

This starts all infrastructure and services automatically:

- MySQL (port 3306) — both databases created with sample data
- MongoDB (port 27017) — logistics tracking store
- Kafka + Zookeeper (port 9092)
- REST API (port 3000)
- gRPC service (port 9090)
- Logistics, Standard, Express, International delivery services

To stop everything:

```bash
docker compose down
```

To also remove the stored data (volumes):

```bash
docker compose down -v
```

---

### Option B — Local (run services individually)

**Prerequisites:** [Ballerina](https://ballerina.io/downloads/) `2201.9.3` or `2201.10.1`, MySQL, MongoDB, Kafka

Start MySQL and create the databases by running the init scripts:

```bash
mysql -u root -p < mysql/init/01_programdb.sql
mysql -u root -p < mysql/init/02_shopping.sql
```

Then run each service from its own directory:

```bash
# REST API server
cd rest_api/server && bal run .

# gRPC service
cd grpc/service && bal run .

# Kafka services (each in its own terminal, requires Kafka on localhost:9092)
cd kafka/services/logistics    && bal run .
cd kafka/services/standard     && bal run .
cd kafka/services/express      && bal run .
cd kafka/services/international && bal run .
```

Each service reads its credentials from the `Config.toml` in its directory. Edit those files to match your local setup.

---

## Using the Clients

The interactive CLI clients run locally regardless of whether services are running in Docker or locally.

**REST API client:**

```bash
cd rest_api/client && bal run .
```

**gRPC client** (connects to `localhost:9090`):

```bash
cd grpc/client && bal run .
```

**Logistics client** (submit delivery requests / track shipments):

```bash
cd kafka/client && bal run .
```

---

## Project Structure

```text
ballerina-api/
├── docker-compose.yml          # Single command to run everything
├── mysql/
│   └── init/
│       ├── 01_programdb.sql    # Programme management schema + seed data
│       └── 02_shopping.sql     # Shopping service schema + seed data
├── rest_api/
│   ├── server/                 # HTTP service (port 3000)
│   │   ├── service.bal
│   │   ├── records.bal
│   │   ├── database_connector.bal
│   │   ├── Config.toml         # Local dev credentials
│   │   └── Dockerfile
│   └── client/                 # Interactive CLI client
├── grpc/
│   ├── service/                # gRPC service (port 9090)
│   │   ├── onlineshoppingservice_service.bal
│   │   ├── service_interface_pb.bal
│   │   ├── database_connector.bal
│   │   ├── Config.toml
│   │   └── Dockerfile
│   └── client/
└── kafka/
    ├── services/
    │   ├── logistics/           # Central coordinator + MongoDB store
    │   ├── standard/            # Standard delivery (2-day)
    │   ├── express/             # Express delivery (1-day)
    │   └── international/       # International delivery (5-day)
    └── client/                  # Logistics CLI client
```

---

## Configuration

All credentials are externalised. To change defaults, edit the `Config.toml` in the relevant service directory (local dev) or the `environment` block in `docker-compose.yml` (Docker).

| Variable | Default | Used by |
| -------- | ------- | ------- |
| `dbHost` | `localhost` | REST API, gRPC |
| `dbPort` | `3306` | REST API, gRPC |
| `dbUser` | `admin` | REST API, gRPC |
| `dbPassword` | `password` | REST API, gRPC |
| `dbName` | *(per service)* | REST API, gRPC |
| `kafkaUrl` | `localhost:9092` | All Kafka services |
| `mongoHost` | `localhost` | Logistics service |
| `mongoPort` | `27017` | Logistics service |

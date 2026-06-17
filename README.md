# go-microservices-course-chat-server

Go chat service built as part of a microservices learning project.

## Project purpose

This repository contains a small chat service used for practicing Go microservice development. It demonstrates how to define a gRPC API, run a Go service, persist chat metadata in PostgreSQL, and manage database migrations with Goose.

## Course and learning context

The project was created as coursework while learning microservice fundamentals. It is intentionally compact and educational rather than production-ready. The code is useful for studying service boundaries, protobuf/gRPC contracts, Docker-based local infrastructure, and PostgreSQL migrations.

## Tech stack

- Go
- gRPC and Protocol Buffers
- PostgreSQL
- Goose database migrations
- Docker and Docker Compose
- GitHub Actions for build/test automation

## Service responsibilities

The chat server currently provides a gRPC API for:

- creating chats with a list of usernames;
- deleting chats by identifier;
- accepting a send-message request and logging the message payload.

PostgreSQL is used to store chat records. Message history persistence is not implemented in this archived learning version.

## Repository status and limitations

This repository is prepared for archive/public visibility. It is a learning project and has several limitations:

- no authentication or authorization;
- no production secret management;
- no WebSocket gateway in this repository;
- no message history table or query API;
- minimal error modeling;
- limited test coverage.

## Environment variables

Copy the example file before running locally:

```bash
cp .env.example .env
```

Supported variables:

| Variable | Purpose |
| --- | --- |
| `PG_DATABASE_NAME` | PostgreSQL database name used by Docker Compose. |
| `PG_USER` | PostgreSQL user used by Docker Compose. |
| `PG_PASSWORD` | PostgreSQL password for local development only. |
| `PG_PORT` | Host port mapped to PostgreSQL. |
| `PG_DSN` | Application PostgreSQL connection string. |
| `MIGRATION_DIR` | Directory containing Goose migration files. |
| `MIGRATION_DSN` | PostgreSQL connection string used by migrations. |
| `GRPC_HOST` | Host/interface for the gRPC server. |
| `GRPC_PORT` | Port for the gRPC server. |

Do not commit real environment files or credentials. `.env`, `.env.*`, and `prod.env` are ignored by Git.

## Local run instructions

1. Create local environment configuration:

   ```bash
   cp .env.example .env
   ```

2. Start PostgreSQL:

   ```bash
   docker compose up -d pg
   ```

3. Run migrations. If Goose is installed locally, use:

   ```bash
   goose -dir ./migrations postgres "$MIGRATION_DSN" up -v
   ```

   Alternatively, use the migration container:

   ```bash
   docker compose up migrator
   ```

4. Run the gRPC server:

   ```bash
   go run ./cmd/grpc_server --config-path .env
   ```

5. Run the sample gRPC client in another terminal:

   ```bash
   go run ./cmd/grpc_client --config-path .env
   ```

## API overview

The protobuf contract lives in `api/chat_server_v1/chat_server.proto`.

The gRPC service exposes:

- `Create(CreateRequest) returns (CreateResponse)` — creates a chat and returns its ID;
- `Delete(DeleteRequest) returns (google.protobuf.Empty)` — deletes a chat by ID;
- `SendMessage(SendMessageRequest) returns (google.protobuf.Empty)` — accepts a message payload and logs it.

There is no WebSocket API in this repository.

## Repository metadata

Suggested GitHub repository description:

> Go chat service built as part of a microservices learning project.

Suggested topics:

`go`, `golang`, `microservices`, `chat-service`, `websocket`, `postgresql`, `docker`, `coursework`, `learning`

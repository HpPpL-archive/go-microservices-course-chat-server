FROM golang:1.20.3-alpine AS builder

WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN go build -o ./bin/crud_chat_server ./cmd/grpc_server/main.go

FROM alpine:latest

WORKDIR /app
COPY --from=builder /src/bin/crud_chat_server .

CMD ["./crud_chat_server"]

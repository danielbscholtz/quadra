# Common commands for the project. Run `make <target>` from the repository root.

COMPOSE := docker compose -f deploy/compose/docker-compose.yml

.PHONY: up down test lint

## up: start the local services (MySQL) in the background
up:
	$(COMPOSE) up -d

## down: stop the local services (data stays in the volume)
down:
	$(COMPOSE) down

## test: run the Go tests with the race detector
test:
	cd backend && go test -race ./...

## lint: run golangci-lint on the Go code
lint:
	cd backend && golangci-lint run ./...

.PHONY: dev build test install docker-up docker-down help

help:
	@echo "Make Commands:"
	@echo "  make dev         - Start development"
	@echo "  make build       - Build for production"
	@echo "  make test        - Run tests"
	@echo "  make install     - Install dependencies"
	@echo "  make docker-up   - Start Docker"
	@echo "  make docker-down - Stop Docker"

dev:
	docker-compose up -d

docker-up:
	docker-compose up -d

docker-down:
	docker-compose down

build:
	npm run build

test:
	npm run test

install:
	npm run install

.DEFAULT_GOAL := help

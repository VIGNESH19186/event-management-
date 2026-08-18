.PHONY: help setup install dev build test clean docker-build docker-up docker-down migrate seed

# Color output
BLUE=\033[0;34m
GREEN=\033[0;32m
YELLOW=\033[1;33m
NC=\033[0m

help: ## Show this help message
	@echo "$(BLUE)Event Management Platform - Make Commands$(NC)"
	@echo ""
	@echo "$(YELLOW)Setup & Installation:$(NC)"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "} {printf "  $(GREEN)%-20s$(NC) %s\n", $$1, $$2}' | head -20
	@echo ""
	@echo "$(YELLOW)Development:$(NC)"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "} {printf "  $(GREEN)%-20s$(NC) %s\n", $$1, $$2}' | tail -30

# ============ SETUP & INSTALLATION ============

setup: ## Complete project setup (install dependencies & init database)
	@echo "$(BLUE)Setting up Event Management Platform...$(NC)"
	@chmod +x setup-project.sh
	@./setup-project.sh
	@echo "$(GREEN)✓ Setup complete!$(NC)"

install-frontend: ## Install frontend dependencies
	@echo "$(BLUE)Installing frontend dependencies...$(NC)"
	@cd frontend && npm install
	@echo "$(GREEN)✓ Frontend dependencies installed$(NC)"

install-backend: ## Install backend dependencies
	@echo "$(BLUE)Installing backend dependencies...$(NC)"
	@cd backend && npm install
	@echo "$(GREEN)✓ Backend dependencies installed$(NC)"

install: install-frontend install-backend ## Install all dependencies

# ============ ENVIRONMENT ============

env-frontend: ## Setup frontend .env file
	@if [ ! -f frontend/.env.local ]; then \
		cp frontend/.env.example frontend/.env.local; \
		echo "$(GREEN)✓ Created frontend/.env.local$(NC)"; \
	else \
		echo "$(YELLOW)frontend/.env.local already exists$(NC)"; \
	fi

env-backend: ## Setup backend .env file
	@if [ ! -f backend/.env ]; then \
		cp backend/.env.example backend/.env; \
		echo "$(GREEN)✓ Created backend/.env$(NC)"; \
	else \
		echo "$(YELLOW)backend/.env already exists$(NC)"; \
	fi

env: env-frontend env-backend ## Setup all environment files

# ============ DEVELOPMENT ============

dev: ## Start all services (frontend + backend)
	@echo "$(BLUE)Starting development environment...$(NC)"
	@echo "Frontend: $(BLUE)http://localhost:3000$(NC)"
	@echo "Backend: $(BLUE)http://localhost:5000$(NC)"
	@echo ""
	@docker-compose up -d

dev-frontend: ## Start only frontend (development mode)
	@echo "$(BLUE)Starting frontend development server...$(NC)"
	@cd frontend && npm start

dev-backend: ## Start only backend (development mode)
	@echo "$(BLUE)Starting backend development server...$(NC)"
	@cd backend && npm run dev

dev-db: ## Start only database (PostgreSQL)
	@echo "$(BLUE)Starting database...$(NC)"
	@docker-compose up -d db
	@echo "$(GREEN)✓ Database running on localhost:5432$(NC)"

logs: ## Show docker logs
	@docker-compose logs -f

logs-frontend: ## Show frontend logs
	@docker-compose logs -f frontend

logs-backend: ## Show backend logs
	@docker-compose logs -f backend

logs-db: ## Show database logs
	@docker-compose logs -f db

shell-backend: ## Open backend shell in Docker container
	@docker-compose exec backend sh

shell-db: ## Open database shell
	@docker-compose exec db psql -U eventhub_user -d eventhub_dev

# ============ BUILDING ============

build: ## Build production-ready frontend and backend
	@echo "$(BLUE)Building frontend...$(NC)"
	@cd frontend && npm run build
	@echo "$(GREEN)✓ Frontend build complete$(NC)"
	@echo ""

build-frontend: ## Build frontend only
	@echo "$(BLUE)Building frontend...$(NC)"
	@cd frontend && npm run build
	@echo "$(GREEN)✓ Frontend build complete$(NC)"

build-backend: ## Build backend (if applicable)
	@echo "$(BLUE)Preparing backend for production...$(NC)"
	@cd backend && npm ci --only=production
	@echo "$(GREEN)✓ Backend ready$(NC)"

docker-build: ## Build Docker images
	@echo "$(BLUE)Building Docker images...$(NC)"
	@docker-compose build
	@echo "$(GREEN)✓ Docker images built$(NC)"

# ============ TESTING ============

test: ## Run all tests
	@echo "$(BLUE)Running tests...$(NC)"
	@echo "$(BLUE)Frontend tests:$(NC)"
	@cd frontend && npm test -- --watchAll=false --passWithNoTests
	@echo ""
	@echo "$(BLUE)Backend tests:$(NC)"
	@cd backend && npm test

test-frontend: ## Run frontend tests only
	@echo "$(BLUE)Running frontend tests...$(NC)"
	@cd frontend && npm test -- --watchAll=false

test-backend: ## Run backend tests only
	@echo "$(BLUE)Running backend tests...$(NC)"
	@cd backend && npm test

test-watch: ## Run tests in watch mode
	@echo "$(BLUE)Running tests in watch mode...$(NC)"
	@cd frontend && npm test

test-coverage: ## Generate test coverage reports
	@echo "$(BLUE)Generating coverage reports...$(NC)"
	@cd frontend && npm test -- --coverage --watchAll=false
	@cd backend && npm test -- --coverage

# ============ LINTING & FORMATTING ============

lint: ## Run linters
	@echo "$(BLUE)Linting code...$(NC)"
	@cd frontend && npm run lint 2>/dev/null || true
	@cd backend && npm run lint 2>/dev/null || true
	@echo "$(GREEN)✓ Linting complete$(NC)"

format: ## Format code with prettier
	@echo "$(BLUE)Formatting code...$(NC)"
	@cd frontend && npm run format 2>/dev/null || true
	@cd backend && npm run format 2>/dev/null || true
	@echo "$(GREEN)✓ Code formatted$(NC)"

# ============ DATABASE ============

db-init: ## Initialize database schema
	@echo "$(BLUE)Initializing database...$(NC)"
	@docker-compose exec db psql -U eventhub_user -d eventhub_dev -f /docker-entrypoint-initdb.d/init.sql
	@echo "$(GREEN)✓ Database initialized$(NC)"

db-reset: ## Reset database (drop and recreate)
	@echo "$(YELLOW)⚠ This will delete all data. Continue? [y/N]$(NC)"
	@read -r response; \
	if [ "$$response" = "y" ]; then \
		docker-compose down -v; \
		docker-compose up -d db; \
		sleep 5; \
		make db-init; \
		echo "$(GREEN)✓ Database reset complete$(NC)"; \
	else \
		echo "$(YELLOW)Cancelled$(NC)"; \
	fi

db-seed: ## Seed database with sample data
	@echo "$(BLUE)Seeding database...$(NC)"
	@cd backend && npm run seed
	@echo "$(GREEN)✓ Database seeded$(NC)"

db-migrate: ## Run database migrations
	@echo "$(BLUE)Running migrations...$(NC)"
	@cd backend && npm run migrate
	@echo "$(GREEN)✓ Migrations complete$(NC)"

# ============ DOCKER ============

docker-up: ## Start Docker containers
	@echo "$(BLUE)Starting Docker containers...$(NC)"
	@docker-compose up -d
	@echo "$(GREEN)✓ Containers running$(NC)"
	@echo "Frontend: $(BLUE)http://localhost:3000$(NC)"
	@echo "Backend: $(BLUE)http://localhost:5000$(NC)"

docker-down: ## Stop Docker containers
	@echo "$(BLUE)Stopping Docker containers...$(NC)"
	@docker-compose down
	@echo "$(GREEN)✓ Containers stopped$(NC)"

docker-logs: ## Show Docker logs
	@docker-compose logs -f

docker-clean: ## Remove Docker containers, volumes, and images
	@echo "$(YELLOW)⚠ This will remove all containers and volumes. Continue? [y/N]$(NC)"
	@read -r response; \
	if [ "$$response" = "y" ]; then \
		docker-compose down -v; \
		docker-compose rmi; \
		echo "$(GREEN)✓ Docker cleaned$(NC)"; \
	else \
		echo "$(YELLOW)Cancelled$(NC)"; \
	fi

docker-ps: ## Show running containers
	@docker-compose ps

# ============ DEPLOYMENT ============

deploy-dev: ## Deploy to development environment
	@echo "$(BLUE)Deploying to development...$(NC)"
	@git push origin develop
	@echo "$(GREEN)✓ Deployment triggered$(NC)"

deploy-prod: ## Deploy to production environment
	@echo "$(YELLOW)⚠ Production deployment. Continue? [y/N]$(NC)"
	@read -r response; \
	if [ "$$response" = "y" ]; then \
		git push origin main; \
		echo "$(GREEN)✓ Production deployment triggered$(NC)"; \
	else \
		echo "$(YELLOW)Cancelled$(NC)"; \
	fi

# ============ CLEANING ============

clean: ## Clean build artifacts and cache
	@echo "$(BLUE)Cleaning build artifacts...$(NC)"
	@rm -rf frontend/build frontend/dist
	@rm -rf backend/dist
	@echo "$(GREEN)✓ Cleaned$(NC)"

clean-dependencies: ## Clean all node_modules
	@echo "$(BLUE)Removing node_modules...$(NC)"
	@rm -rf frontend/node_modules backend/node_modules
	@echo "$(GREEN)✓ node_modules removed$(NC)"

distclean: clean clean-dependencies ## Full clean (everything)
	@echo "$(GREEN)✓ Distclean complete$(NC)"

# ============ UTILITIES ============

check-health: ## Check service health status
	@echo "$(BLUE)Checking service health...$(NC)"
	@curl -s http://localhost:5000/health | python3 -m json.tool || echo "Backend: Not running"
	@curl -s http://localhost:3000 | head -1 || echo "Frontend: Not running"
	@docker-compose ps

version: ## Show project version
	@echo "Event Management Platform v1.0.0"
	@echo "Frontend version: $$(cd frontend && npm pkg get version 2>/dev/null | tr -d '\"')"
	@echo "Backend version: $$(cd backend && npm pkg get version 2>/dev/null | tr -d '\"')"

info: ## Show project information
	@echo "$(BLUE)Project Information:$(NC)"
	@echo "Name: Event Management Platform"
	@echo "Version: 1.0.0"
	@echo "Frontend Port: 3000"
	@echo "Backend Port: 5000"
	@echo "Database: PostgreSQL (port 5432)"
	@echo ""
	@echo "$(BLUE)Key Directories:$(NC)"
	@find . -maxdepth 2 -type d -name src -o -name components -o -name pages | head -10

# ============ DEFAULT ============

.DEFAULT_GOAL := help

# ============ SPECIAL TARGETS ============

.PHONY: .ALWAYS
.ALWAYS:

.SILENT: help

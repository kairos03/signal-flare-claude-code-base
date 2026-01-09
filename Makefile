.PHONY: help install dev-backend dev-frontend dev test-backend test-frontend test lint-backend lint-frontend lint format-backend format-frontend format typecheck-backend typecheck-frontend typecheck pre-commit-install pre-commit build deploy down logs clean db-up db-down

help:
	@echo "Usage: make [target]"
	@echo ""
	@echo "Development:"
	@echo "  install        Install all dependencies (backend + frontend)"
	@echo "  dev-backend    Run backend dev server"
	@echo "  dev-frontend   Run frontend dev server"
	@echo "  dev            Run both backend and frontend (requires 2 terminals)"
	@echo ""
	@echo "Testing:"
	@echo "  test-backend   Run backend tests"
	@echo "  test-frontend  Run frontend tests"
	@echo "  test           Run all tests"
	@echo ""
	@echo "Linting:"
	@echo "  lint-backend   Lint backend code"
	@echo "  lint-frontend  Lint frontend code"
	@echo "  lint           Lint all code"
	@echo ""
	@echo "Formatting:"
	@echo "  format-backend   Format backend code (ruff)"
	@echo "  format-frontend  Format frontend code (prettier)"
	@echo "  format           Format all code"
	@echo ""
	@echo "Type Checking:"
	@echo "  typecheck-backend   Type check backend (ty)"
	@echo "  typecheck-frontend  Type check frontend (tsc)"
	@echo "  typecheck           Type check all code"
	@echo ""
	@echo "Database:"
	@echo "  db-up          Start PostgreSQL container"
	@echo "  db-down        Stop PostgreSQL container"
	@echo ""
	@echo "Deployment:"
	@echo "  build          Build Docker image"
	@echo "  deploy         Deploy with docker-compose"
	@echo "  down           Stop all containers"
	@echo "  logs           Follow app logs"
	@echo ""
	@echo "Pre-commit:"
	@echo "  pre-commit-install  Install pre-commit hooks"
	@echo "  pre-commit          Run pre-commit on all files"
	@echo ""
	@echo "Cleanup:"
	@echo "  clean          Remove build artifacts and caches"

# Development
install:
	cd backend && uv sync
	cd frontend && pnpm install

dev-backend:
	cd backend && DB_SCHEMA=dev SKIP_EMAIL_VERIFICATION=true uv run uvicorn app.main:app --reload --port 8000

dev-frontend:
	cd frontend && pnpm dev

dev:
	@echo "Run 'make dev-backend' and 'make dev-frontend' in separate terminals"

# Testing
test-backend:
	cd backend && uv run pytest

test-frontend:
	cd frontend && pnpm test

test: test-backend test-frontend

# Linting
lint-backend:
	cd backend && uv run ruff check .

lint-frontend:
	cd frontend && pnpm lint

lint: lint-backend lint-frontend

# Formatting
format-backend:
	cd backend && uv run ruff format .

format-frontend:
	cd frontend && pnpm format

format: format-backend format-frontend

# Type Checking
typecheck-backend:
	cd backend && uv run ty check app/

typecheck-frontend:
	cd frontend && pnpm exec tsc --noEmit

typecheck: typecheck-backend typecheck-frontend

# Pre-commit
pre-commit-install:
	cd backend && uv run pre-commit install

pre-commit:
	cd backend && uv run pre-commit run --all-files

# Database
db-up:
	docker run -d --name signal-flare-db \
		-e POSTGRES_USER=postgres \
		-e POSTGRES_PASSWORD=postgres \
		-e POSTGRES_DB=signal_flare \
		-p 5432:5432 \
		postgres:17-alpine

db-down:
	docker stop signal-flare-db && docker rm signal-flare-db

# Deployment
build:
	cd deploy && docker-compose build

deploy:
	cd deploy && docker-compose up --build -d

down:
	cd deploy && docker-compose down

logs:
	cd deploy && docker-compose logs -f app

# Cleanup
clean:
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name ".pytest_cache" -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name "node_modules" -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name "dist" -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name ".venv" -exec rm -rf {} + 2>/dev/null || true

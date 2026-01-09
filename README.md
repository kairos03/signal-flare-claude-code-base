# Signal Flare Claude Code Base

web application base Claude Code Settings

## Tech Stack

- **Backend**: FastAPI (Python, managed with uv)
- **Frontend**: React with Ant Design (managed with pnpm)
- **Database**: PostgreSQL
- **Deployment**: Docker Compose (nginx + backend + frontend)
- **Architecture Pattern**: MVVM

## Project Structure

```
signal-flare/
├── backend/           # FastAPI application
│   ├── app/
│   │   ├── core/      # Config, database connection
│   │   ├── models/    # SQLAlchemy ORM models
│   │   ├── schemas/   # Pydantic schemas
│   │   ├── routers/   # API endpoints
│   │   ├── services/  # Business logic
│   │   └── main.py    # FastAPI app entry point
│   └── tests/
├── frontend/          # React application
│   └── src/
│       ├── components/    # Reusable UI components
│       ├── views/         # Page components (View layer)
│       ├── viewmodels/    # State management & logic (ViewModel layer)
│       ├── models/        # Data types & API interfaces (Model layer)
│       └── services/      # API client services
├── deploy/            # Deployment configuration
├── docs/              # Documentation
└── Makefile
```

## Getting Started

### Prerequisites

- Python 3.11+
- Node.js 18+
- [uv](https://github.com/astral-sh/uv) (Python package manager)
- [pnpm](https://pnpm.io/) (Node.js package manager)
- Docker & Docker Compose

### Installation

```bash
# Install all dependencies
make install
```

### Database Setup

```bash
# Start PostgreSQL container
make db-up
```

### Running Development Servers

```bash
# Terminal 1: Run backend server (port 8000)
make dev-backend

# Terminal 2: Run frontend server (port 5173)
make dev-frontend
```

## Development Commands

| Command                | Description                         |
| ---------------------- | ----------------------------------- |
| `make install`       | Install all dependencies            |
| `make dev-backend`   | Run backend dev server (port 8000)  |
| `make dev-frontend`  | Run frontend dev server (port 5173) |
| `make test`          | Run all tests                       |
| `make test-backend`  | Run backend tests                   |
| `make test-frontend` | Run frontend tests                  |
| `make lint`          | Lint all code                       |
| `make format`        | Format all code                     |
| `make typecheck`     | Type check all code                 |
| `make db-up`         | Start PostgreSQL container          |
| `make db-down`       | Stop PostgreSQL container           |

## Deployment

```bash
# Build and deploy with Docker Compose
make deploy

# View logs
make logs

# Stop all containers
make down
```

## Architecture

### MVVM Pattern (Frontend)

- **Model**: Data structures and API response types in `models/`
- **View**: React components in `views/` - pure UI rendering
- **ViewModel**: Custom hooks in `viewmodels/` - state management, business logic, API calls

### Backend Layers

- **Routers**: HTTP endpoint definitions, request/response handling
- **Services**: Business logic, database operations
- **Models**: SQLAlchemy ORM definitions
- **Schemas**: Pydantic models for request/response validation

## Documentation

See `docs/` folder for detailed guides:

- [Workflow Guide](docs/workflow-guide.md) - Development workflow and phases
- [Agent System](docs/agent-system.md) - Agent roles and delegation
- [API Specification](docs/api-spec.md) - API endpoints documentation
- [Design System](docs/design-system.md) - UI/UX design guidelines
- [Test Strategy](docs/test-strategy.md) - Testing approach and guidelines

## License

MIT

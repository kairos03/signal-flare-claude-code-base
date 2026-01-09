# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Signal Flare - One-on-one meeting management web application.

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
└── Makefile
```

## Development Commands

```bash
make install           # Install all dependencies
make dev-backend       # Run backend dev server (port 8000)
make dev-frontend      # Run frontend dev server (port 5173)
make test-backend      # Run backend tests
make test-frontend     # Run frontend tests
make test              # Run all tests
make db-up             # Start local PostgreSQL container
```

## Architecture Notes

### MVVM Pattern (Frontend)

- **Model**: Data structures and API response types in `models/`
- **View**: React components in `views/` - pure UI rendering
- **ViewModel**: Custom hooks in `viewmodels/` - state management, business logic, API calls

### Backend Layers

- **Routers**: HTTP endpoint definitions, request/response handling
- **Services**: Business logic, database operations
- **Models**: SQLAlchemy ORM definitions
- **Schemas**: Pydantic models for request/response validation

## Common Mistakes to Avoid

### Frontend

- View 컴포넌트에서 직접 API 호출 금지 → 반드시 ViewModel hook 통해서
- useState로 복잡한 상태 관리 금지 → useReducer 사용
- Ant Design 외 UI 라이브러리 임의 추가 금지

### Backend

- Router에 비즈니스 로직 작성 금지 → Service 레이어로 분리
- SQLAlchemy 모델에서 직접 비즈니스 로직 금지
- Pydantic schema 없이 dict 반환 금지

### General

- 테스트 없이 기능 구현 완료 선언 금지
- console.log / print 디버깅 코드 커밋 금지
- 타입 무시(type: ignore, any) 남용 금지

## Coding Style

### Language

- 코드 주석: 영어
- 사용자 에러 메시지: 영어
- Git 커밋 메시지: 영어

### Naming Conventions

- Frontend: camelCase (변수, 함수), PascalCase (컴포넌트, 타입)
- Backend: snake_case (변수, 함수), PascalCase (클래스)
- 파일명: kebab-case (frontend), snake_case (backend)

### Code Quality

- TypeScript strict mode 준수
- Python type hints 필수
- 함수는 단일 책임 원칙 준수 (20줄 이하 권장)

## Git Branch Policy

모든 피치(Standard/Full Flow) 개발은 git worktree와 브랜치 분기를 사용합니다.

```bash
# Branch naming: pitch/{pitch_id}-{short-name}
git worktree add ../signal-flare-pitch-017 -b pitch/017-template-management

# Quick Flow는 main에서 직접 작업 가능
```

## Workflow Commands

```
/start-feature <name>   # 워크플로우 시작 (worktree 생성)
/handoff                # Phase 전환 + 에이전트 자동 호출
/auto-pipeline          # PLANNING 이후 자동 진행 (→ DONE)
/qa-round               # QA 검증 라운드
/commit-push-pr         # 완료 및 PR 생성
/check-status           # 현재 상태 확인
```

## Agent System (6 Agents)

```
PLANNING:        feature-planner (기획 + 설계 + UI 통합)
IMPLEMENTATION:  fastapi-backend, frontend-senior-react, integrator
TESTING:         tester (테스트 전략 + 코드 + QA 통합)
SUPPORT:         problem-solver (크로스 도메인 버그)
```

### Agent Selection Guide

| 상황 | 에이전트 |
|------|---------|
| 새 기능 기획 | `feature-planner` |
| Backend API 구현 | `fastapi-backend` |
| Frontend 화면 구현 | `frontend-senior-react` |
| Mock → Real API | `integrator` |
| 테스트/QA | `tester` |
| 버그 (원인 불명) | `problem-solver` |

## Related Documentation

상세 가이드는 `docs/` 폴더 참조:

- `docs/workflow-guide.md` - 워크플로우 트랙 및 Phase 상세
- `docs/agent-system.md` - 에이전트 역할 및 위임 원칙
- `docs/templates/feature-spec-template.md` - Feature Spec 템플릿
- `docs/guides/planning-checklist.md` - 기획 체크리스트
- `docs/api-spec.md` - API 명세
- `docs/design-system.md` - 디자인 시스템 가이드

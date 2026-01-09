# Shared Context (Cached)

> **Purpose**: 모든 에이전트가 공유하는 프로젝트 컨텍스트. 캐싱을 통해 비용 절감 및 일관성 확보.
> **Update**: 프로젝트 구조 변경 시 또는 새 기능 시작 시 업데이트.

---

## 1. Project Overview

**Project**: Signal Flare - One-on-one meeting management web application
**Repository**: signal-flare

---

## 2. Tech Stack

| Layer | Technology | Notes |
|-------|------------|-------|
| **Backend** | FastAPI + SQLAlchemy | Python 3.11+, async, uv package manager |
| **Frontend** | React 18 + Ant Design | TypeScript strict, pnpm package manager |
| **Database** | PostgreSQL | Alembic migrations |
| **Architecture** | MVVM (Frontend) | View → ViewModel → Service → API |
| **Deployment** | Docker Compose | nginx + backend + frontend |

---

## 3. Project Structure

```
signal-flare/
├── backend/app/
│   ├── core/          # Config, database, exceptions
│   ├── models/        # SQLAlchemy ORM models
│   ├── schemas/       # Pydantic request/response schemas
│   ├── routers/       # API endpoints (thin layer)
│   ├── services/      # Business logic (thick layer)
│   └── main.py        # FastAPI app entry
├── frontend/src/
│   ├── components/    # Reusable UI components
│   ├── views/         # Page components (View layer)
│   ├── viewmodels/    # Custom hooks (ViewModel layer)
│   ├── models/        # TypeScript interfaces (Model layer)
│   ├── services/      # API client services
│   └── mocks/         # Mock data for development
├── docs/
│   ├── pitches/       # Feature specifications (ShapeUp)
│   ├── architecture/  # Technical architecture documents
│   ├── api-spec.md    # API specification
│   └── design-system.md
└── .claude/
    ├── agents/        # Agent definitions
    ├── commands/      # Slash commands
    └── shared-context.md (this file)
```

---

## 4. Architecture Patterns

### Backend (FastAPI)
```
Router (thin) → Service (thick) → Model (ORM)
     ↓              ↓                ↓
  HTTP handling  Business logic   DB operations
  Validation     Error handling   Relationships
  Auth deps      Transactions
```

### Frontend (MVVM)
```
View (React Component) → ViewModel (Custom Hook) → Service → API
         ↓                        ↓                   ↓
    Pure UI render         State management      HTTP calls
    Event handlers         Business logic        Error handling
    Ant Design             useReducer/useState   Response mapping
```

---

## 5. Coding Conventions

### Language
- Code comments: English
- User-facing messages: Korean
- Git commits: English (Conventional Commits)

### Naming
| Context | Convention | Example |
|---------|------------|---------|
| Frontend variables | camelCase | `meetingList`, `handleSubmit` |
| Frontend components | PascalCase | `MeetingEditor`, `ActionItemList` |
| Frontend files | kebab-case | `meeting-editor.tsx` |
| Backend variables | snake_case | `meeting_list`, `user_id` |
| Backend classes | PascalCase | `MeetingService`, `UserSchema` |
| Backend files | snake_case | `meeting_service.py` |

### Quality Rules
- TypeScript strict mode (no `any`, no `type: ignore`)
- Python type hints required
- Functions < 20 lines recommended
- No business logic in View components
- No direct API calls in View (use ViewModel)

---

## 6. Current Sprint Context

### Active Feature
- **Pitch**: `docs/pitches/in-progress/012-organization-user-system.md`
- **Architecture**: `docs/architecture/012-organization-user-system.md`
- **Priority**: P0 (Foundation for all collaboration features)
- **Size**: Big Batch (2-3 weeks)

### Key Decisions (ADRs from Architecture Doc)
1. **Single Organization per User** (MVP): One user belongs to one org only
2. **JWT includes organization_id**: Fast auth, minimal DB queries
3. **nanoid invite codes**: URL-safe 10 chars, collision-resistant
4. **Dependency Injection permissions**: FastAPI Depends for role checks
5. **MeetingSeries replaces OneOnOne**: participant1_id/participant2_id structure

### Implementation Status
- [x] Architecture design completed
- [x] UI/UX design completed
- [x] Backend Phase 1-3 (Organization, Auth, Members)
- [ ] Backend Phase 4-5 (MeetingSeries migration)
- [ ] Frontend implementation
- [ ] Integration
- [ ] QA

---

## 7. API Patterns

### Authentication
- JWT Bearer token in Authorization header
- Token contains: `user_id`, `organization_id`, `role`
- Refresh token flow supported

### Response Format
```json
// Success (list)
{ "items": [...], "total": 10 }

// Success (single)
{ "id": 1, "name": "...", ... }

// Error
{ "detail": "Error message in Korean" }
```

### Common HTTP Status
- 200: Success
- 201: Created
- 400: Validation error
- 401: Unauthorized
- 403: Forbidden (permission)
- 404: Not found
- 422: Unprocessable entity

---

## 8. Testing Patterns

### Backend
- pytest + pytest-asyncio
- Test database with transactions
- Service layer unit tests

### Frontend
- Playwright for E2E
- Allure for reporting
- Tests in `frontend/e2e/`

### Commands
```bash
make test-backend    # Run backend tests
make test-frontend   # Run frontend tests
pnpm exec playwright test  # E2E tests
```

---

## 9. Document References

| Document | Purpose | Location |
|----------|---------|----------|
| Current Task | Agent handoff context | `docs/current-task.md` |
| Workflow State | Progress tracking | `docs/workflow-state.md` |
| API Spec | Endpoint definitions | `docs/api-spec.md` |
| Design System | UI components & tokens | `docs/design-system.md` |
| Pitch Template | Feature spec format | `docs/pitches/_template.md` |

---

## 10. Agent Quick Reference

| Agent | Responsibility | Key Inputs |
|-------|---------------|------------|
| product-planner | Feature specification | User needs → Pitch doc |
| software-architect | Technical design | Pitch → Architecture doc |
| ui-ux-designer | UI/UX specification | Pitch → Design in Pitch |
| fastapi-backend | Backend implementation | Architecture → Code |
| frontend-senior-react | Frontend implementation | Architecture + Design → Code |
| integrator | Mock → API transition | Both codebases |
| problem-solver | Cross-domain bugs | Any codebase |
| qa-engineer | Testing & validation | All docs → QA report |

---

## 11. Workflow with QA Feedback Loop

```
┌─────────────────────────────────────────────────────────────────────────┐
│                           DEVELOPMENT WORKFLOW                          │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                         │
│   product-planner                                                       │
│         │                                                               │
│         ▼                                                               │
│   ┌─────────────────────────────────────┐                              │
│   │ software-architect + ui-ux-designer │ (병렬)                        │
│   └─────────────────────────────────────┘                              │
│         │                                                               │
│         ▼                                                               │
│   ┌─────────────────────────────────────┐                              │
│   │ fastapi-backend + frontend-react    │ (병렬)                        │
│   │              │                      │                              │
│   │    problem-solver (횡단 이슈)        │                              │
│   └─────────────────────────────────────┘                              │
│         │                                                               │
│         ▼                                                               │
│     integrator                                                          │
│         │                                                               │
│         ▼                                                               │
│   ┌─────────────────────────────────────────────────────────────────┐  │
│   │                      QA FEEDBACK LOOP                           │  │
│   │                                                                 │  │
│   │   qa-engineer ──► 버그 발견? ──► Yes ──► Bug Report 작성       │  │
│   │        ▲                │                      │                │  │
│   │        │               No                      ▼                │  │
│   │        │                │         ┌────────────────────────┐   │  │
│   │        │                │         │ 버그 유형별 에이전트 할당: │   │  │
│   │        │                │         │ • Backend → fastapi    │   │  │
│   │        │                │         │ • Frontend → react     │   │  │
│   │        │                │         │ • Integration → integr │   │  │
│   │        │                │         │ • Cross → problem-solv │   │  │
│   │        │                │         └────────────────────────┘   │  │
│   │        │                │                      │                │  │
│   │        │                │                      ▼                │  │
│   │        │                │              버그 수정 완료            │  │
│   │        │                │                      │                │  │
│   │        │                │                      ▼                │  │
│   │        └────────────────┼──────────── 재검증 (회귀 테스트)      │  │
│   │                         │                      │                │  │
│   │                         │            ┌────────┴────────┐       │  │
│   │                         │            ▼                 ▼       │  │
│   │                         │        Pass (Verified)    Fail       │  │
│   │                         │            │                 │       │  │
│   │                         ▼            │                 └──► 루프 │  │
│   │                      QA 완료 ◄───────┘                         │  │
│   └─────────────────────────────────────────────────────────────────┘  │
│         │                                                               │
│         ▼                                                               │
│       DONE                                                              │
│                                                                         │
└─────────────────────────────────────────────────────────────────────────┘
```

### QA Feedback Loop Rules
1. **버그 발견 시**: `docs/workflow-state.md`의 QA Bugs 섹션에 등록
2. **에이전트 할당**: 버그 유형(Backend/Frontend/Integration/Cross-Domain)에 따라 자동 할당
3. **수정 완료 시**: Bug Status를 `Resolved`로 변경
4. **재검증**: qa-engineer가 수정 확인 + 회귀 테스트
5. **완료 조건**: 모든 버그가 `Verified` 상태여야 DONE 진행 가능

---

*Last updated: 2026-01-01*

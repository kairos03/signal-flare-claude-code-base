# Agent System

프로젝트에서 사용하는 에이전트 시스템 상세 정의입니다.

## Agent Overview (6개)

```
┌─────────────────────────────────────────────────────────────────┐
│                        PLANNING (1)                             │
│                      feature-planner                            │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                     IMPLEMENTATION (3)                          │
│  fastapi-backend │ frontend-senior-react │ integrator          │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                        TESTING (1)                              │
│                          tester                                 │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                        SUPPORT (1)                              │
│                      problem-solver                             │
└─────────────────────────────────────────────────────────────────┘
```

---

## Agents

### `feature-planner`

| 속성 | 내용 |
|------|------|
| **Role** | Feature Planner - 기획 + 설계 + UI 통합 |
| **이전** | product-planner + software-architect + ui-ux-designer 통합 |
| **Input** | 사용자 요청, 기존 패턴 분석 |
| **Output** | `docs/specs/XXX-feature.md` (Feature Spec) |
| **Phase** | PLANNING |

**산출물 포함 내용:**
- Problem/Appetite/No-gos
- User Flow + Screen States
- API Contract + TypeScript Types + Mock Data
- Test Scenarios (QA 선행)

---

### `fastapi-backend`

| 속성 | 내용 |
|------|------|
| **Role** | Backend Developer - FastAPI API 구현 |
| **Input** | Feature Spec (Technical Design 섹션) |
| **Output** | API 엔드포인트, 모델, 마이그레이션 |
| **Phase** | IMPLEMENTATION |

---

### `frontend-senior-react`

| 속성 | 내용 |
|------|------|
| **Role** | Frontend Developer - React/MVVM 구현 |
| **Input** | Feature Spec (UX + Technical Design 섹션) |
| **Output** | View, ViewModel, Service 컴포넌트 |
| **Phase** | IMPLEMENTATION |

---

### `integrator`

| 속성 | 내용 |
|------|------|
| **Role** | Integration Specialist - Mock → Real API 전환 |
| **Input** | Backend + Frontend 완료 상태 |
| **Output** | Integration Report, API Contract 검증 |
| **Phase** | INTEGRATION |

---

### `tester`

| 속성 | 내용 |
|------|------|
| **Role** | Tester - 테스트 전략 + 코드 + QA 통합 |
| **이전** | test-architect + test-engineer + qa-engineer 통합 |
| **Input** | Feature Spec (Test Scenarios 섹션), 구현된 코드 |
| **Output** | 테스트 코드, QA Report, Bug Report |
| **Phase** | TESTING, QA |

**담당 업무:**
- 테스트 전략 수립 (Full Flow)
- pytest, Playwright 테스트 작성
- E2E 검증 (Playwright MCP)
- 버그 리포트 및 릴리즈 체크리스트

---

### `problem-solver`

| 속성 | 내용 |
|------|------|
| **Role** | Problem Solver - 크로스 도메인 이슈 해결 |
| **Input** | 버그 리포트, 불명확한 이슈 |
| **Output** | Bug Fix, 진단 리포트 |
| **Phase** | Any (필요시) |

---

## Workflow

```
┌────────────────────────────────────────────────────────────────────┐
│                    SIGNAL FLARE WORKFLOW                           │
├────────────────────────────────────────────────────────────────────┤
│                                                                    │
│  /start-feature                                                    │
│       │                                                            │
│       ▼                                                            │
│  feature-planner ──► Feature Spec 생성                             │
│       │                                                            │
│       ▼                                                            │
│  ┌─────────────────────────────────────┐                          │
│  │ fastapi-backend + frontend (병렬)    │                          │
│  └─────────────────────────────────────┘                          │
│       │                                                            │
│       ▼                                                            │
│  integrator ──► Mock → Real API 전환                               │
│       │                                                            │
│       ▼                                                            │
│  tester ──► 테스트 + QA 검증                                       │
│       │                                                            │
│       ▼ (버그 없음)                                                │
│  DONE                                                              │
│                                                                    │
└────────────────────────────────────────────────────────────────────┘
```

---

## Phase → Agent Mapping

| Phase | Agent | 설명 |
|-------|-------|------|
| PLANNING | feature-planner | Feature Spec 생성 |
| IMPLEMENTATION | fastapi-backend, frontend-senior-react | 병렬 구현 |
| INTEGRATION | integrator | API 연동 |
| TESTING | tester | 테스트 작성 + QA |
| QA_FIX | problem-solver 또는 해당 dev | 버그 수정 |
| DONE | - | 완료 |

---

## Delegation Principles

1. **Planning** → `feature-planner`
2. **Backend 구현** → `fastapi-backend`
3. **Frontend 구현** → `frontend-senior-react`
4. **API 연동** → `integrator`
5. **모든 테스트/QA** → `tester`
6. **크로스 도메인 버그** → `problem-solver`
7. **도메인 불명확** → `problem-solver`

---

## Quick Reference

| 상황 | 사용 에이전트 |
|------|-------------|
| 새 기능 기획 | `feature-planner` |
| API 구현 | `fastapi-backend` |
| 화면 구현 | `frontend-senior-react` |
| Mock → Real 전환 | `integrator` |
| 테스트 작성 | `tester` |
| E2E 검증 | `tester` |
| QA 검증 | `tester` |
| 버그 수정 (원인 불명) | `problem-solver` |
| 리팩토링 (소규모) | `problem-solver` |

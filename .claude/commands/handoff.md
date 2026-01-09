# Agent Handoff Skill

Phase 전환과 에이전트 자동 호출을 담당하는 워크플로우 핵심 커맨드입니다.

## 핵심 개념

```
┌─────────────────────────────────────────────────────────────────┐
│  /handoff = Phase 전환 + 상태 업데이트 + 에이전트 자동 호출      │
└─────────────────────────────────────────────────────────────────┘

PLANNING ──► IMPLEMENTATION ──► INTEGRATION ──► TESTING ──► DONE
    │              │                 │              │
    ▼              ▼                 ▼              ▼
 feature       backend           integrator      tester
 planner      + frontend
              (병렬)
```

## 실행 순서

### 1. 현재 상태 확인

```bash
cat docs/workflow-state.md
```

확인할 것:
- **Current Feature**: 현재 작업 중인 기능
- **Phase**: 현재 단계
- **Agent Status**: 현재 에이전트, 진행률

### 2. Feature Spec 확인

```bash
cat docs/specs/XXX-feature-name.md
```

확인할 것:
- **Implementation Checklist**: 해당 Phase 항목 완료 여부

### 3. Phase 전환 매핑

| 현재 Phase | 전환 조건 | 다음 Phase | 호출 에이전트 |
|-----------|----------|-----------|--------------|
| PLANNING | feature-planner 완료 | IMPLEMENTATION | fastapi-backend + frontend (병렬) |
| IMPLEMENTATION | backend + frontend 모두 완료 | INTEGRATION | integrator |
| INTEGRATION | integrator 완료 | TESTING | tester |
| TESTING | tester 완료, 버그 0 | DONE | - |
| QA_FIX | 버그 수정 완료 | TESTING (재검증) | tester |

### 4. workflow-state.md 업데이트

```markdown
| [current_agent] | ✅ Done | [현재 시간] | 100% | [완료 요약] |
| [next_agent] | 🔄 In Progress | [현재 시간] | 0% | 시작 |
```

### 5. 에이전트 호출

**Phase별 호출 에이전트:**

| Phase | Task tool subagent_type |
|-------|------------------------|
| PLANNING | `feature-planner` |
| IMPLEMENTATION | `fastapi-backend-developer`, `frontend-senior-react` (병렬) |
| INTEGRATION | `integrator` |
| TESTING | `tester` |

**병렬 호출 (IMPLEMENTATION Phase):**
```
Task tool #1: subagent_type="fastapi-backend-developer"
Task tool #2: subagent_type="frontend-senior-react"
→ 두 에이전트를 동시에 호출
```

### 6. 핸드오프 완료 메시지

```
═══════════════════════════════════════════════════════════════
🔄 HANDOFF COMPLETE
═══════════════════════════════════════════════════════════════

📋 현재 기능: [Feature Name]
✅ 완료: [previous_phase]
➡️  다음: [next_phase]
🤖 호출 에이전트: [agent_name(s)]

📁 참조:
   - Feature Spec: docs/specs/XXX-feature.md

═══════════════════════════════════════════════════════════════
```

---

## 전체 워크플로우

```
┌────────────────────────────────────────────────────────────────────┐
│                    SIGNAL FLARE WORKFLOW                           │
├────────────────────────────────────────────────────────────────────┤
│                                                                    │
│  /start-feature 018-feature-name                                   │
│       │                                                            │
│       ▼                                                            │
│  /handoff  ──► PLANNING ──► feature-planner 호출                   │
│       │                                                            │
│       ▼                                                            │
│  /handoff  ──► IMPLEMENTATION ──► backend + frontend 병렬 호출     │
│       │                                                            │
│       ▼                                                            │
│  /handoff  ──► INTEGRATION ──► integrator 호출                     │
│       │                                                            │
│       ▼                                                            │
│  /handoff  ──► TESTING ──► tester 호출                             │
│       │                                                            │
│       ▼ (버그 없음)                                                 │
│  /commit-push-pr  ──► DONE                                         │
│                                                                    │
└────────────────────────────────────────────────────────────────────┘
```

## Agent 목록 (6개)

| Agent | Role |
|-------|------|
| feature-planner | 기획 + 설계 + UI (통합) |
| fastapi-backend | Backend API 구현 |
| frontend-senior-react | Frontend 구현 |
| integrator | Mock → Real API |
| tester | 테스트 + QA (통합) |
| problem-solver | 크로스 도메인 버그 |

## 주의사항

- **핸드오프 전 반드시 완료 조건 확인**
- **병렬 에이전트는 둘 다 완료되어야 다음 Phase**
- **버그 발견 시 QA_FIX로 전환**

# Check Status Skill

현재 워크플로우 상태를 빠르게 파악합니다. BMAD의 workflow-status와 유사한 기능입니다.

## 실행 순서

### 1. workflow-state.md 읽기

```bash
cat docs/workflow-state.md
```

### 2. 상태 요약 출력

```
═══════════════════════════════════════════════════════════════
📊 WORKFLOW STATUS
═══════════════════════════════════════════════════════════════

🎯 Current Feature: [Feature Name]
📋 Pitch ID: [XXX]
🏷️  Track: [Quick/Standard/Full]
📍 Phase: [PLANNING/DESIGN/IMPLEMENTATION/INTEGRATION/TESTING/QA/DONE]
🚫 Blocked: [Yes/No] ([Blocker if any])

═══════════════════════════════════════════════════════════════
👥 AGENT STATUS
═══════════════════════════════════════════════════════════════

[Phase별 관련 에이전트만 표시]

Planning:
  └─ product-planner: [✅ Done / 🔄 In Progress / ⏳ Waiting]

Design:
  ├─ software-architect: [status]
  └─ ui-ux-designer: [status]

Implementation:
  ├─ fastapi-backend: [status]
  └─ frontend-senior-react: [status]

Integration:
  └─ integrator: [status]

Testing & QA:
  ├─ test-engineer: [status]
  └─ qa-engineer: [status]

═══════════════════════════════════════════════════════════════
📈 PROGRESS
═══════════════════════════════════════════════════════════════

[■■■■■■■□□□] 70% - [현재 Phase 설명]

Completed:
  ✅ Planning (product-planner)
  ✅ Design (architect, designer)
  ✅ Backend Implementation

In Progress:
  🔄 Frontend Implementation (60%)

Remaining:
  ⏳ Integration
  ⏳ QA

═══════════════════════════════════════════════════════════════
📝 RECENT ACTIVITY (Last 5)
═══════════════════════════════════════════════════════════════

[Recent Activity Log에서 최근 5개 항목]

═══════════════════════════════════════════════════════════════
🐛 ACTIVE BUGS
═══════════════════════════════════════════════════════════════

[QA Bugs 섹션에서 Open/In Progress 상태인 버그만]

[없으면]: ✅ No active bugs

═══════════════════════════════════════════════════════════════
➡️  NEXT ACTION
═══════════════════════════════════════════════════════════════

[현재 상태에 따른 다음 액션 제안]

예시:
- "frontend-senior-react 에이전트가 Frontend 구현을 계속 진행하세요"
- "/handoff를 실행하여 다음 에이전트로 전환하세요"
- "BUG-001을 수정한 후 qa-engineer에게 재검증 요청하세요"

═══════════════════════════════════════════════════════════════
```

### 3. 상세 옵션

사용자가 상세 정보를 요청하면:

#### 3a. Pitch 상세 (`--pitch` 또는 "pitch 상세")

```bash
cat docs/pitches/*/[XXX]-*.md
```

출력:
- Problem 요약
- Appetite (규모, 우선순위)
- Solution 핵심 기능 목록
- Implementation Checklist 진행률

#### 3b. 버그 상세 (`--bugs` 또는 "버그 상세")

workflow-state.md의 QA Bugs 섹션 전체 출력:
- 모든 버그 목록 (Active + Resolved)
- 각 버그의 상세 정보
- 버그 통계 테이블

#### 3c. 히스토리 (`--history` 또는 "히스토리")

Recent Activity Log 전체 출력:
- 모든 활동 기록
- 에이전트별 필터링 가능

### 4. 이상 상태 감지

다음 상황 감지 시 경고 출력:

#### 4a. 오래된 작업

```
⚠️  WARNING: 현재 에이전트가 24시간 이상 In Progress 상태입니다.
   Last Update: [timestamp]
   Agent: [agent_name]

   조치: 작업을 계속하거나, 블로커가 있다면 Blocked로 변경하세요.
```

#### 4b. Phase 불일치

```
⚠️  WARNING: Phase와 Agent Status가 일치하지 않습니다.
   Phase: IMPLEMENTATION
   But: software-architect가 아직 In Progress 상태

   조치: /handoff를 실행하여 상태를 정리하세요.
```

#### 4c. 미해결 버그 (QA Phase)

```
⚠️  WARNING: QA Phase인데 미해결 버그가 있습니다.
   Active Bugs: 2 (Critical: 1, Major: 1)

   조치: 버그를 먼저 수정하거나 QA_FIX Phase로 전환하세요.
```

### 5. Quick Track 상태

Quick Track인 경우 간소화된 출력:

```
═══════════════════════════════════════════════════════════════
⚡ QUICK TRACK STATUS
═══════════════════════════════════════════════════════════════

📋 Task: [Task Name]
📍 Status: [In Progress / Done]
👤 Agent: [담당 에이전트]

Progress:
  - [x] 구현 완료
  - [ ] 기본 테스트 통과

참조: docs/current-task.md
═══════════════════════════════════════════════════════════════
```

### 6. 기능 없음 상태

현재 진행 중인 기능이 없으면:

```
═══════════════════════════════════════════════════════════════
📊 WORKFLOW STATUS
═══════════════════════════════════════════════════════════════

ℹ️  현재 진행 중인 기능이 없습니다.

📂 Backlog Features:
   - 015: Meeting Detail Enhancement (DESIGN Phase 대기)
   - 007: Notification Reminder (Planning 대기)
   - 011: Note Sharing (Planning 대기)

➡️  다음 액션:
   - /start-feature로 새 기능을 시작하세요
   - 또는 Backlog에서 기능을 선택하여 계속하세요

═══════════════════════════════════════════════════════════════
```

## 출력 포맷 옵션

### 기본 (요약)
위의 전체 포맷

### 간단 (`--brief` 또는 "간단히")
```
📍 [Feature Name] | Phase: [PHASE] | Agent: [current_agent] | Progress: [XX]%
```

### JSON (`--json`)
```json
{
  "feature": "Feature Name",
  "pitch_id": "XXX",
  "track": "standard",
  "phase": "IMPLEMENTATION",
  "blocked": false,
  "current_agent": "frontend-senior-react",
  "progress_percent": 70,
  "active_bugs": 0
}
```

## TodoWrite 활용

상태 확인 자체는 단순 조회이므로 TodoWrite 불필요.
단, 이상 상태 감지 시 해결 작업을 todo로 추적 가능.

## 주의사항

- **읽기 전용** - 이 Skill은 상태를 변경하지 않음
- **정확한 정보** - workflow-state.md가 최신 상태여야 정확한 정보 제공
- **다른 Skill과 연계** - 상태 확인 후 /handoff, /start-feature 등으로 이어서 작업

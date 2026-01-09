# Start Feature Skill

새 기능 개발을 시작합니다. Track 선택, Pitch 문서 생성, workflow-state 초기화, **Git Worktree 생성**을 자동화합니다.

## 실행 순서

### 1. 기존 문서 확인 (중복 체크)

```bash
# 기존 Pitch 확인
ls docs/pitches/backlog/
ls docs/pitches/in-progress/
ls docs/pitches/completed/
```

- 유사한 기능이 이미 있는지 확인
- 있다면 사용자에게 알리고 진행 여부 확인

### 2. Track 선택 (사용자 확인 필수)

| Track | 조건 | Pitch 필요 | 예상 시간 |
|-------|------|-----------|----------|
| ⚡ Quick | 버그 수정, 작은 UI 변경 | ❌ | < 2시간 |
| 📋 Standard | 새 기능, 새 화면, API 추가 | ✅ | 1-3일 |
| 🏗️ Full | 시스템 전반 변경, 새 도메인 | ✅ + Arch | 1주+ |

**사용자에게 물어볼 것:**
- "이 기능의 규모는 어느 정도인가요? (Quick/Standard/Full)"
- "간단히 무엇을 만들려고 하나요?"

### 3. Pitch ID 결정

```bash
# 가장 높은 Pitch ID 찾기
ls docs/pitches/*/[0-9]*.md | sort -t/ -k4 -n | tail -1
```

- 새 ID = 기존 최대 ID + 1
- 형식: `XXX-feature-name.md` (XXX는 3자리 숫자)

### 4. Quick Track인 경우

Pitch 문서 없이 `docs/current-task.md`만 업데이트:

```markdown
# Current Task

## Task
- **제목**: [기능명]
- **Track**: ⚡ Quick
- **시작**: [현재 시간]
- **담당**: [단일 에이전트]

## 문제
[1-2문장 문제 정의]

## 해결 방법
[간단한 해결 방법]

## 완료 조건
- [ ] 구현 완료
- [ ] 기본 테스트 통과
```

→ 즉시 구현 시작

### 5. Standard/Full Track인 경우

#### 5a. Git Worktree 생성 (필수)

Standard/Full Track은 반드시 별도 worktree에서 작업합니다.

```bash
# 현재 worktree 목록 확인
git worktree list

# 새 브랜치와 worktree 생성
git worktree add ../signal-flare-pitch-XXX -b pitch/XXX-feature-name

# worktree 디렉토리로 이동 안내
echo "다음 명령어로 새 worktree로 이동하세요:"
echo "cd ../signal-flare-pitch-XXX"
```

**Branch Naming Convention:**
```
pitch/{pitch_id}-{short-name}
```

**예시:**
- `pitch/017-template-management`
- `pitch/018-notification-system`

**사용자 안내:**
```
⚠️ 새 worktree가 생성되었습니다!

📁 Worktree 경로: ../signal-flare-pitch-XXX
🌿 Branch: pitch/XXX-feature-name

→ 새 터미널에서 다음 명령어를 실행하세요:
  cd ../signal-flare-pitch-XXX
  make install

→ 그 후 Claude Code를 새 디렉토리에서 다시 시작하세요.
```

#### 5b. Pitch 문서 생성

`docs/pitches/_template.md`를 복사하여 `docs/pitches/backlog/XXX-feature-name.md` 생성

**frontmatter 초기화:**
```yaml
---
pitch_id: "XXX"
title: "[Feature Name]"
created_at: "[현재 날짜]"
author: "product-planner"
track: "[standard|full]"
branch: "pitch/XXX-feature-name"
worktree: "../signal-flare-pitch-XXX"

workflow:
  phase: "PLANNING"
  steps_completed: []
  current_step: "problem-definition"
  current_agent: "product-planner"
  last_updated: "[현재 시간 ISO 8601]"

input_documents: []
---
```

#### 5c. workflow-state.md 업데이트

```markdown
## Current Feature

| Field | Value |
|-------|-------|
| **Feature** | [Feature Name] |
| **Pitch ID** | XXX |
| **Branch** | `pitch/XXX-feature-name` |
| **Worktree** | `../signal-flare-pitch-XXX` |
| **Phase** | `PLANNING` |
| **Blocked** | No |
| **Blocker** | - |
```

#### 5d. Agent Status 초기화

```markdown
## Agent Status (Pitch XXX: [Feature Name])

| Agent | Status | Last Update | Progress | Notes |
|-------|--------|-------------|----------|-------|
| product-planner | 🔄 In Progress | [현재 시간] | 0% | 기획 시작 |
| software-architect | ⏳ Waiting | - | - | Planning 완료 후 시작 |
| ui-ux-designer | ⏳ Waiting | - | - | Planning 완료 후 시작 |
| fastapi-backend | ⏳ Waiting | - | - | Design 완료 후 시작 |
| frontend-senior-react | ⏳ Waiting | - | - | Design 완료 후 시작 |
| integrator | ⏳ Waiting | - | - | Implementation 완료 후 시작 |
| qa-engineer | ⏳ Waiting | - | - | Integration 완료 후 시작 |
```

#### 5e. Recent Activity Log 추가

```markdown
| [현재 시간] | product-planner | **Pitch XXX 시작** | [Feature Name] 기획 시작, Track: [track] |
```

### 6. 다음 단계 안내

**Quick Track:**
```
✅ current-task.md 업데이트 완료
→ 즉시 구현을 시작하세요.
→ 완료 후 /commit-by-feature로 커밋하세요.
```

**Standard/Full Track:**
```
✅ Git Worktree 생성: ../signal-flare-pitch-XXX
✅ Branch 생성: pitch/XXX-feature-name
✅ Pitch 문서 생성: docs/pitches/backlog/XXX-feature-name.md
✅ workflow-state.md 초기화 완료

⚠️ 중요: 새 Worktree에서 작업을 계속하세요!

→ 새 터미널에서 실행:
  cd ../signal-flare-pitch-XXX
  make install
  claude  # Claude Code 재시작

→ product-planner 에이전트로 Pitch 문서 작성을 시작하세요.
→ 작성할 섹션:
  1. Problem (문제 정의)
  2. Appetite (투자 범위)
  3. Solution (해결책 - 유저 플로우, 와이어프레임)
  4. Rabbit Holes (피해야 할 함정)
  5. No-gos (범위 제외)
  6. Technical Notes (기술 참고사항)
  7. Implementation Checklist
```

## TodoWrite 활용

각 단계를 todo 항목으로 추적하여 진행상황 표시:
- 기존 문서 확인
- Track 선택
- Pitch ID 결정
- Git Worktree 생성 (Standard/Full)
- 문서 생성/업데이트
- 다음 단계 안내

## 주의사항

- Quick Track은 2시간 이상 걸리면 Standard로 전환 고려
- Pitch ID는 절대 중복되면 안 됨
- workflow-state.md는 항상 단일 Current Feature만 유지
- 이전 Feature가 DONE이 아니면 새 Feature 시작 전 확인 필요
- **Standard/Full Track은 반드시 별도 worktree에서 작업** (main 브랜치 보호)
- Worktree 경로는 프로젝트 루트와 같은 레벨에 생성 (`../signal-flare-pitch-XXX`)
- 브랜치 네이밍: `pitch/{pitch_id}-{short-name}` 형식 준수

## Worktree 정리 (피처 완료 후)

피처 완료 및 PR 머지 후:
```bash
# main 디렉토리로 이동
cd /path/to/signal-flare

# 브랜치 삭제
git branch -d pitch/XXX-feature-name

# Worktree 제거
git worktree remove ../signal-flare-pitch-XXX

# 정리
git worktree prune
```

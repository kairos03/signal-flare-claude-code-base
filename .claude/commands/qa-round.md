# QA Round Skill

QA 라운드를 시작하고 테스트 실행 + 리포트 생성을 자동화합니다.

## 실행 순서

### 1. 현재 상태 확인

```bash
cat docs/workflow-state.md
```

확인할 것:
- Phase가 `QA` 또는 `QA_FIX`인지
- 현재 Pitch ID와 Feature Name
- 이전 QA Round 결과 (있다면)

### 2. 테스트 환경 준비

#### 2a. Backend 테스트 환경

```bash
# QA 스키마로 DB 마이그레이션
DB_SCHEMA=qa cd backend && ../.venv/bin/alembic upgrade head

# Backend 서버 시작 (QA 스키마)
DB_SCHEMA=qa cd backend && uvicorn app.main:app --reload --port 8000
```

#### 2b. Frontend 테스트 환경

```bash
# Frontend 개발 서버 시작
cd frontend && pnpm dev
```

### 3. 테스트 실행

#### 3a. Backend Unit Tests

```bash
cd backend && ../.venv/bin/python -m pytest -v
```

결과 기록:
- 총 테스트 수
- 통과/실패 수
- 실패한 테스트 목록

#### 3b. Frontend Unit Tests

```bash
cd frontend && pnpm test
```

결과 기록:
- 총 테스트 수
- 통과/실패 수
- 실패한 테스트 목록

#### 3c. E2E Tests

```bash
cd frontend && pnpm exec playwright test
```

결과 기록:
- 총 테스트 수
- 통과/실패 수
- 실패한 테스트 목록
- 스크린샷 경로 (실패 시)

### 4. QA 리포트 생성

`qa-reports/[날짜]/[시간]-[feature-name].md` 생성:

```markdown
# QA Report: [Feature Name]

> **Pitch ID**: [XXX]
> **QA Round**: [N]
> **Date**: [YYYY-MM-DD HH:MM]
> **QA Engineer**: qa-engineer

---

## Executive Summary

| Metric | Value |
|--------|-------|
| **Overall Status** | ✅ PASS / ⚠️ PASS WITH NOTES / ❌ FAIL |
| **Backend Tests** | [X]/[Y] passed |
| **Frontend Tests** | [X]/[Y] passed |
| **E2E Tests** | [X]/[Y] passed |
| **Critical Bugs** | [N] |
| **Major Bugs** | [N] |
| **Minor Bugs** | [N] |
| **Release Ready** | Yes / No |

---

## Test Results

### Backend Unit Tests

| Test Suite | Status | Passed | Failed | Skipped |
|------------|--------|--------|--------|---------|
| [suite_name] | ✅/❌ | [n] | [n] | [n] |
| ... | ... | ... | ... | ... |
| **Total** | | **[X]** | **[Y]** | **[Z]** |

**Failed Tests:**
- `test_name`: [failure reason]
- ...

### Frontend Unit Tests

| Test Suite | Status | Passed | Failed | Skipped |
|------------|--------|--------|--------|---------|
| [suite_name] | ✅/❌ | [n] | [n] | [n] |
| ... | ... | ... | ... | ... |
| **Total** | | **[X]** | **[Y]** | **[Z]** |

**Failed Tests:**
- `test_name`: [failure reason]
- ...

### E2E Tests

| Test File | Status | Passed | Failed |
|-----------|--------|--------|--------|
| [file.spec.ts] | ✅/❌ | [n] | [n] |
| ... | ... | ... | ... |
| **Total** | | **[X]** | **[Y]** |

**Failed Tests:**
- `test_name`: [failure reason]
- Screenshot: [path]
- ...

---

## Bug Report

### New Bugs Found

[버그가 있으면 workflow-state.md의 Bug Template 형식으로 작성]

### [BUG-XXX-001] Bug Title
- **Severity**: Critical / Major / Minor / Trivial
- **Type**: Backend / Frontend / Integration
- **Status**: Open
- **QA Round**: [N]

**재현 단계**:
1. ...

**예상 결과**: ...
**실제 결과**: ...

---

## Manual Testing Checklist

### Functional Tests

- [ ] [Test case 1]
- [ ] [Test case 2]
- ...

### Edge Cases

- [ ] [Edge case 1]
- [ ] [Edge case 2]
- ...

### Cross-browser Testing

- [ ] Chrome
- [ ] Firefox
- [ ] Safari
- [ ] Mobile (responsive)

---

## Release Checklist

- [ ] All automated tests pass
- [ ] No Critical or Major bugs
- [ ] Manual testing completed
- [ ] Performance acceptable
- [ ] Accessibility verified
- [ ] Documentation updated

---

## Recommendations

[QA 의견 및 권장사항]

---

## Next Steps

[버그가 있으면]
1. 버그를 workflow-state.md의 QA Bugs 섹션에 등록
2. Phase를 `QA_FIX`로 변경
3. 해당 에이전트에게 버그 수정 요청
4. 수정 완료 후 다음 QA Round 진행

[버그가 없으면]
1. Phase를 `DONE`으로 변경
2. Pitch 문서를 `completed/`로 이동
3. 릴리즈 준비
```

### 5. workflow-state.md 업데이트

#### 5a. Agent Status 업데이트

```markdown
| qa-engineer | 🔄 In Progress | [현재 시간] | [진행률]% | QA Round [N] 진행 중 |
```

#### 5b. 버그 발견 시

QA Bugs 섹션에 버그 추가 (Bug Template 사용)

#### 5c. Phase 업데이트

- 버그 있음 → Phase: `QA_FIX`
- 버그 없음 → Phase: `DONE`

#### 5d. Recent Activity Log 추가

```markdown
| [현재 시간] | qa-engineer | **QA Round [N] 완료** | [요약: X bugs found, Y tests passed] |
```

### 6. 결과 출력

```
═══════════════════════════════════════════════════════════════
🧪 QA ROUND [N] COMPLETE
═══════════════════════════════════════════════════════════════

📋 Feature: [Feature Name] (Pitch [XXX])
📅 Date: [YYYY-MM-DD HH:MM]

═══════════════════════════════════════════════════════════════
📊 TEST RESULTS
═══════════════════════════════════════════════════════════════

Backend:  [██████████] 100% (45/45 passed)
Frontend: [████████░░]  80% (16/20 passed)
E2E:      [██████████] 100% (15/15 passed)

═══════════════════════════════════════════════════════════════
🐛 BUGS FOUND
═══════════════════════════════════════════════════════════════

Critical: 0
Major:    1 (BUG-XXX-001)
Minor:    2 (BUG-XXX-002, BUG-XXX-003)

═══════════════════════════════════════════════════════════════
📄 REPORT GENERATED
═══════════════════════════════════════════════════════════════

qa-reports/2026-01-03/10-30-feature-name.md

═══════════════════════════════════════════════════════════════
➡️  NEXT STEPS
═══════════════════════════════════════════════════════════════

[버그가 있으면]
❌ Release NOT Ready

1. 버그가 workflow-state.md에 등록되었습니다
2. Phase가 QA_FIX로 변경되었습니다
3. 다음 에이전트에게 버그 수정을 요청하세요:
   - BUG-XXX-001 → frontend-senior-react
   - BUG-XXX-002 → fastapi-backend
4. 수정 완료 후 /qa-round를 다시 실행하세요

[버그가 없으면]
✅ Release Ready!

1. Phase가 DONE으로 변경되었습니다
2. Pitch 문서를 completed/로 이동하세요:
   mv docs/pitches/in-progress/XXX-feature.md docs/pitches/completed/
3. /commit-by-feature로 최종 커밋하세요
4. 배포를 진행하세요

═══════════════════════════════════════════════════════════════
```

### 7. QA_FIX 재검증 모드

Phase가 `QA_FIX`이고 버그가 `Resolved` 상태일 때:

```
═══════════════════════════════════════════════════════════════
🔄 QA REVALIDATION MODE
═══════════════════════════════════════════════════════════════

이전 Round에서 발견된 버그가 수정되었습니다.
재검증을 진행합니다.

Bugs to Verify:
- BUG-XXX-001: [title] (Resolved by frontend-senior-react)
- BUG-XXX-002: [title] (Resolved by fastapi-backend)

[재검증 후]

✅ BUG-XXX-001: Verified - 수정 확인됨
✅ BUG-XXX-002: Verified - 수정 확인됨

모든 버그가 Verified 되었습니다.
회귀 테스트를 실행합니다...
```

## 테스트 시나리오 자동 생성

Pitch 문서의 Solution 섹션을 기반으로 테스트 시나리오 제안:

```markdown
## Suggested Test Scenarios

Based on Pitch [XXX] - [Feature Name]:

### Happy Path Tests
1. [User Flow 1에서 파생된 테스트]
2. [User Flow 2에서 파생된 테스트]

### Edge Case Tests
1. [Rabbit Holes에서 파생된 엣지 케이스]
2. [No-gos 경계에서의 동작 확인]

### Integration Tests
1. [API Contract 검증]
2. [Frontend-Backend 연동 확인]
```

## TodoWrite 활용

QA Round 진행을 todo 항목으로 추적:
- 테스트 환경 준비
- Backend 테스트 실행
- Frontend 테스트 실행
- E2E 테스트 실행
- QA 리포트 생성
- 버그 등록 (있다면)
- workflow-state.md 업데이트

## 주의사항

- **QA 스키마 사용 필수** - dev 데이터 오염 방지
- **모든 테스트 실행** - 일부만 실행하면 안 됨
- **버그는 반드시 등록** - workflow-state.md와 QA 리포트 양쪽에
- **재검증 시 회귀 테스트 포함** - 버그 수정이 다른 곳에 영향 주는지 확인
- **스크린샷 보존** - E2E 실패 시 증거 자료

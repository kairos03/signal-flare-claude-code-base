# Cleanup Skill

프로젝트 문서 및 코드를 정리합니다. Pitch 완료 후 또는 주기적으로 실행하여 프로젝트를 깔끔하게 유지합니다.

## 실행 순서

### 1. 완료된 Pitch 문서 이동

```bash
# backlog에 있는 완료된 Pitch를 completed로 이동
ls docs/pitches/backlog/
ls docs/pitches/completed/
```

workflow-state.md의 Completed Features를 확인하고, backlog에 남아있는 완료된 Pitch를 completed 폴더로 이동:

```bash
mv docs/pitches/backlog/{pitch-id}-*.md docs/pitches/completed/
```

### 2. workflow-state.md 정리

workflow-state.md를 간소화합니다:

- Current Feature를 IDLE 상태로 초기화 (작업 완료 시)
- 완료된 상세 Progress Details 제거 (요약만 유지)
- Recent Activity Log를 최근 10개로 축소
- 해결된 버그 상세 내용 축소 (통계만 유지)

**정리 전**: 상세한 진행 기록, 버그 재현 단계 등 모든 내용 포함
**정리 후**: 핵심 요약, 통계, 최근 활동만 유지

### 3. current-task.md 초기화

진행 중인 작업이 없으면 초기화:

```markdown
# Current Task

> **Last Updated**: {today}
> **Status**: No active task

---

## Available Next Actions

1. **Start new feature**: `/start-feature <pitch-id>-<name>`
2. **Continue backlog**: [다음 우선순위 피처]

---

## Backlog Features

| Pitch ID | Feature | Status |
|----------|---------|--------|
| ... | ... | ... |

---

## Recently Completed

| Pitch ID | Feature | Completed |
|----------|---------|-----------|
| ... | ... | ... |

---

*Use `/check-status` to see detailed workflow state.*
```

### 4. QA 리포트 아카이브

7일 이상 지난 QA 리포트를 archive 폴더로 이동:

```bash
mkdir -p qa-reports/archive
# 오래된 폴더 이동 (예: 2025-12-* 폴더)
mv qa-reports/2025-* qa-reports/archive/
```

### 5. Integration/Test 리포트 아카이브

완료된 Pitch의 임시 리포트를 아카이브:

```bash
mkdir -p docs/archive
mv docs/integration-report-*.md docs/archive/
mv docs/test-report-*.md docs/archive/
```

### 6. 임시 요약 문서 삭제

design-system.md 등에 이미 통합된 임시 요약 문서 삭제:

```bash
# 예시 (실제 파일 확인 후 삭제)
rm docs/*-summary.md
rm docs/*-design-*.md  # design-system.md는 제외
```

**주의**: 삭제 전 해당 내용이 다른 문서에 통합되었는지 확인

### 7. 정리 결과 출력

```
═══════════════════════════════════════════════════════════════
📋 CLEANUP COMPLETE
═══════════════════════════════════════════════════════════════

✅ Pitch Documents
   - Moved to completed/: [list]
   - Remaining in backlog/: [count] pitches

✅ workflow-state.md
   - Before: [X] lines
   - After: [Y] lines ([Z]% reduction)

✅ current-task.md
   - Status: Reset to idle

✅ QA Reports
   - Archived: [folders]
   - Active: [folders]

✅ Temporary Documents
   - Archived: [files]
   - Deleted: [files]

═══════════════════════════════════════════════════════════════
📁 Final Structure
═══════════════════════════════════════════════════════════════

docs/
├── api-spec.md
├── current-task.md
├── design-system.md
├── workflow-state.md
├── archive/           ← Archived reports
├── architecture/
└── pitches/
    ├── completed/     ← [X] pitches
    └── backlog/       ← [Y] pitches

qa-reports/
├── [recent dates]/
└── archive/           ← Old reports

═══════════════════════════════════════════════════════════════
```

## 정리 대상 체크리스트

### 문서 정리
- [ ] backlog → completed Pitch 이동
- [ ] workflow-state.md 간소화
- [ ] current-task.md 초기화 (필요시)
- [ ] 임시 요약 문서 삭제

### 리포트 아카이브
- [ ] 7일+ QA 리포트 아카이브
- [ ] Integration 리포트 아카이브
- [ ] Test 리포트 아카이브

### 코드 정리 (선택)
- [ ] 미사용 import 제거
- [ ] console.log/print 제거
- [ ] TODO 주석 검토

## 옵션

### `--dry-run`
실제로 파일을 이동/삭제하지 않고 예상 결과만 출력

### `--docs-only`
문서만 정리 (QA 리포트 제외)

### `--reports-only`
리포트만 아카이브 (문서 정리 제외)

### `--aggressive`
추가 정리:
- 30일+ 아카이브 완전 삭제
- 빈 폴더 제거
- .DS_Store 등 시스템 파일 제거

## 주의사항

- **백업 권장**: 정리 전 git commit 또는 백업 권장
- **확인 후 삭제**: 임시 문서는 통합 여부 확인 후 삭제
- **아카이브 우선**: 삭제보다 아카이브를 우선 (복구 가능하도록)
- **자동화 제한**: 문서 내용 수정은 수동 확인 필요

## 연계 명령어

- `/check-status`: 정리 전 현재 상태 확인
- `/commit-push-pr`: 정리 후 커밋 생성
- `/start-feature`: 정리 후 새 기능 시작

## 실행 빈도 권장

- **Pitch 완료 후**: 필수 실행
- **주 1회**: 정기 정리
- **대규모 리팩토링 전**: 권장 실행

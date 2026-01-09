# Auto Pipeline Skill

PLANNING 완료 후 IMPLEMENTATION → INTEGRATION → TESTING까지 자동 진행.

## 전제 조건

1. Phase == `PLANNING` (feature-planner 완료 상태)
2. Feature Spec 존재 (`docs/specs/XXX-feature.md`)
3. Feature Spec에 Technical Design, UX Design, Test Scenarios 섹션 필수

## 실행 순서

### 1. 사전 검증

```bash
cat docs/workflow-state.md
cat docs/specs/XXX-feature.md
```

검증 항목:
- Phase == PLANNING
- feature-planner Status == Done
- Feature Spec 필수 섹션 존재

검증 실패 시 중단하고 원인 안내.

### 2. IMPLEMENTATION Phase

**Phase 전환:** workflow-state.md의 Phase를 `IMPLEMENTATION`으로 업데이트

**병렬 에이전트 호출 (Task tool 2개 동시 호출):**

```
Task #1: subagent_type="fastapi-backend-developer"
- Feature Spec 기반 Backend API 구현
- 완료 조건: API 엔드포인트, 스키마, 마이그레이션, 단위 테스트

Task #2: subagent_type="frontend-senior-react"
- Feature Spec 기반 Frontend 화면 구현
- 완료 조건: View, ViewModel, Mock API 연동, 컴포넌트 테스트
```

**완료 확인:**
```bash
cd backend && ../.venv/bin/python -m pytest -v
cd frontend && pnpm build
```

둘 다 성공해야 다음 단계 진행.

### 3. INTEGRATION Phase

**Phase 전환:** `INTEGRATION`으로 업데이트

**에이전트 호출:**
```
Task: subagent_type="integrator"
- Mock → 실제 API 전환
- API Contract 검증
```

**완료 확인:**
```bash
cd frontend && pnpm exec playwright test --grep @smoke
```

### 4. TESTING Phase

**Phase 전환:** `TESTING`으로 업데이트

**에이전트 호출:**
```
Task: subagent_type="tester"
- Feature Spec의 Test Scenarios 기반 테스트
- 전체 테스트 실행
- QA Report 생성 (qa-reports/)
```

**결과 처리:**
- 버그 0 → Phase를 `DONE`으로 전환, 파이프라인 완료
- 버그 발견 → QA_FIX 루프 진입

### 5. QA_FIX 루프 (버그 발견 시)

**최대 3회 반복:**

1. Phase를 `QA_FIX`로 전환
2. 버그 유형별 에이전트 호출:
   - Backend 버그 → `fastapi-backend-developer`
   - Frontend 버그 → `frontend-senior-react`
   - 원인 불명 → `problem-solver`
3. 수정 완료 후 Phase를 `TESTING`으로 전환
4. tester 재호출하여 재검증
5. 버그 0이면 DONE, 아니면 루프 반복

3회 초과 시 중단하고 수동 수정 안내.

### 6. 파이프라인 완료

Phase == DONE 도달 시:
- 최종 테스트 결과 요약 출력
- 다음 단계 안내: `/commit-push-pr` 실행

## 옵션

| 옵션 | 설명 |
|------|------|
| (기본) | IMPLEMENTATION → DONE 전체 진행 |
| `--resume` | 중단된 위치에서 재개 |
| `--dry-run` | 실제 실행 없이 계획만 출력 |

## 에러 핸들링

- 테스트 실패: 해당 Phase에서 중단, 에러 출력
- 에이전트 타임아웃: 30분 후 중단
- QA_FIX 3회 초과: 루프 중단, 수동 수정 안내
- Feature Spec 누락: 시작 전 검증에서 차단

## 주의사항

- PLANNING은 항상 수동 (기획 검토 필요)
- backend + frontend 둘 다 완료 후 다음 단계
- QA_FIX 루프 최대 3회
- 중단 시 workflow-state.md에 상태 저장

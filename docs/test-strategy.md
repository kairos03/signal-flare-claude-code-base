# Test Strategy

프로젝트 테스트 전략 및 책임 분담 가이드입니다.

## 테스트 피라미드

```
        ┌───────┐
        │  E2E  │  ← qa-engineer 시나리오 → test-engineer 구현
        │ (10%) │     Playwright
        ├───────┤
        │ Integ │  ← test-engineer 작성
        │ (20%) │     API Integration Tests
        ├───────┤
        │ Unit  │  ← backend/frontend dev (기본) + test-engineer (강화)
        │ (70%) │     pytest, vitest
        └───────┘
```

## 테스트 워크플로우

| Phase            | 담당                   | Input           | Output                            |
| ---------------- | ---------------------- | --------------- | --------------------------------- |
| 1. 시나리오 설계 | qa-engineer            | Pitch 문서      | 테스트 시나리오 (Given-When-Then) |
| 2. 기본 테스트   | backend/frontend dev   | 구현 코드       | Happy path 유닛테스트             |
| 3. 테스트 강화   | test-engineer          | 시나리오 + 코드 | Edge case, Integration, E2E       |
| 4. QA 검증       | qa-engineer            | 전체            | QA 리포트, 릴리즈 체크리스트      |

## 테스트 책임 매트릭스

| 테스트 유형 | 설계           | 구현                 | 검증        |
| ----------- | -------------- | -------------------- | ----------- |
| Unit (기본) | -              | backend/frontend dev | -           |
| Unit (강화) | qa-engineer    | test-engineer        | -           |
| Integration | test-architect | test-engineer        | -           |
| E2E         | qa-engineer    | test-engineer        | qa-engineer |
| 수동 QA     | qa-engineer    | -                    | qa-engineer |

## 테스트 도구

| 영역       | 도구                       |
| ---------- | -------------------------- |
| Backend    | pytest                     |
| Frontend   | vitest                     |
| E2E        | Playwright                 |
| Coverage   | pytest-cov, vitest --coverage |

## 테스트 작성 원칙

### Backend (pytest)

- `backend/tests/conftest.py` fixture 패턴 재사용
- 테스트 격리 원칙 준수 (DB 트랜잭션 롤백)
- Given-When-Then 주석으로 의도 명시

### Frontend (vitest)

- 컴포넌트 렌더링 테스트 기본
- ViewModel 로직 테스트 분리
- Mock API 응답 활용

### E2E (Playwright)

- 핵심 사용자 플로우만 커버
- 환경 독립적 테스트 작성
- 스크린샷 비교 최소화 (flaky 방지)

## Coverage 목표

| 영역              | 목표   |
| ----------------- | ------ |
| Backend (Unit)    | 80%+   |
| Frontend (Unit)   | 70%+   |
| E2E (Critical)    | 핵심 플로우 100% |

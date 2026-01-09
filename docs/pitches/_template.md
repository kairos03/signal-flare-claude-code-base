---
# BMAD-style Workflow Tracking Frontmatter
pitch_id: "XXX"
title: "[Feature Name]"
created_at: "YYYY-MM-DD"
author: "product-planner"
track: "standard"  # quick | standard | full

workflow:
  phase: "PLANNING"  # PLANNING | DESIGN | IMPLEMENTATION | INTEGRATION | TESTING | QA | QA_FIX | DONE
  steps_completed: []
  current_step: "problem-definition"
  current_agent: "product-planner"
  last_updated: "YYYY-MM-DDTHH:MM:SS"

# Input documents referenced during planning (BMAD discover_inputs style)
input_documents: []
  # - path: "docs/pitches/completed/XXX-related-feature.md"
  #   type: "reference"
  # - path: "docs/api-spec.md"
  #   type: "context"
---

# [기능명] Pitch

> **Pitch ID**: XXX
> **작성일**: YYYY-MM-DD
> **작성자**: [에이전트/사용자]
> **Track**: ⚡ Quick / 📋 Standard / 🏗️ Full

## Status

- [ ] Shaping (기획 중)
- [ ] Shaped (기획 완료)
- [ ] Building (개발 중)
- [ ] Shipped (배포 완료)

---

## Problem (문제 정의)

**왜 이 기능이 필요한가?**

- 현재 상황/문제점
- 사용자 페인 포인트
- 해결하지 않으면 어떤 일이 발생하는가?

---

## Appetite (투자 범위)

| 항목 | 내용 |
|------|------|
| **규모** | Small Batch (1-2일) / Big Batch (1-2주) |
| **우선순위** | P0 (필수) / P1 (높음) / P2 (중간) / P3 (낮음) |
| **복잡도** | Low / Medium / High |
| **Track** | Quick (< 2시간) / Standard (1-3일) / Full (1주+) |

---

## Solution (해결책)

### 핵심 기능

1. **기능 1**: 설명
2. **기능 2**: 설명
3. **기능 3**: 설명

### 유저 플로우

```
[시작] → [단계 1] → [단계 2] → [완료]
```

### 텍스트 와이어프레임

```
┌─────────────────────────────────────┐
│ [Header]                            │
├─────────────────────────────────────┤
│                                     │
│  [Main Content Area]                │
│                                     │
│  [컴포넌트 설명]                    │
│                                     │
└─────────────────────────────────────┘
```

---

## Rabbit Holes (피해야 할 함정)

> 개발 중 복잡해질 수 있는 부분, 시간을 잡아먹을 수 있는 영역

- ❌ 피해야 할 것 1
- ❌ 피해야 할 것 2

---

## No-gos (이번 범위에서 제외)

> 이 Pitch에서 **명확히 하지 않는 것**

- 제외 항목 1 (이유: ...)
- 제외 항목 2 (이유: ...)

---

## Technical Notes

### 데이터 모델 변경

```
[모델명]
├── 필드1 (타입)
├── 필드2 (타입)
└── 필드3 (타입)
```

### API 엔드포인트

| Method | Endpoint | 설명 |
|--------|----------|------|
| GET | `/api/v1/...` | ... |
| POST | `/api/v1/...` | ... |

### 구현 참고사항

- 참고사항 1
- 참고사항 2

---

## Implementation Checklist

### Planning (product-planner)
- [ ] Problem 정의
- [ ] Appetite 설정
- [ ] Solution (유저 플로우, 와이어프레임)
- [ ] Rabbit Holes & No-gos 정의

### Design (software-architect + ui-ux-designer)
- [ ] Architecture 문서 작성
- [ ] API Contract 정의
- [ ] UI 스펙 작성
- [ ] 디자인 시스템 업데이트 (필요시)

### Backend (fastapi-backend)
- [ ] 모델 생성
- [ ] Alembic 마이그레이션
- [ ] API 엔드포인트 구현
- [ ] Pydantic Schema 정의
- [ ] 기본 유닛테스트 (happy path)

### Frontend (frontend-senior-react)
- [ ] TypeScript 인터페이스 정의
- [ ] Mock 데이터 생성
- [ ] ViewModel 구현
- [ ] View 컴포넌트 구현
- [ ] 기본 컴포넌트 테스트

### Integration (integrator)
- [ ] Contract 검증 (Backend ↔ Frontend)
- [ ] Mock → Real API 전환
- [ ] Integration Report 작성

### Testing (test-engineer)
- [ ] Edge case 유닛테스트
- [ ] Integration 테스트
- [ ] E2E 테스트

### QA (qa-engineer)
- [ ] 테스트 시나리오 작성
- [ ] 수동 탐색적 테스트
- [ ] QA 리포트 작성
- [ ] 릴리즈 체크리스트 검증

---

## Agent Handoff Log

> 에이전트 간 핸드오프 기록 (자동 업데이트)

| Timestamp | From | To | Notes |
|-----------|------|-----|-------|
| YYYY-MM-DD HH:MM | product-planner | architect + designer | Planning 완료, Design 시작 |

---

## References

- 관련 문서: `docs/...`
- 관련 Pitch: `docs/pitches/.../XXX-....md`
- Architecture: `docs/architecture/XXX-....md`
- QA Report: `qa-reports/YYYY-MM-DD/...`

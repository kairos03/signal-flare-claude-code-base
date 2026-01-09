# Workflow Guide

프로젝트 작업 워크플로우 상세 가이드입니다.

## Workflow Tracks

| 작업 유형 | Track | Feature Spec | 예상 시간 | 참여 에이전트 |
|----------|-------|--------------|----------|--------------|
| 버그 수정, 작은 UI 변경 | ⚡ Quick | ❌ | < 2시간 | 1-2개 |
| 새 기능, 새 화면, API 추가 | 📋 Standard | ✅ | 1-3일 | 4-5개 |
| 시스템 전반 변경, 새 도메인 | 🏗️ Full | ✅ | 1주+ | 전체 |

## 핵심 Commands

```
┌────────────────────────────────────────────────────────────────────┐
│                    WORKFLOW COMMANDS                               │
├────────────────────────────────────────────────────────────────────┤
│  /start-feature <name>  │  워크플로우 시작 (worktree 생성)          │
│  /handoff               │  Phase 전환 + 에이전트 자동 호출          │
│  /auto-pipeline         │  PLANNING 이후 자동 진행 (→ DONE)        │
│  /qa-round              │  QA 검증 라운드                          │
│  /commit-push-pr        │  완료 및 PR 생성                         │
├────────────────────────────────────────────────────────────────────┤
│  /check-status          │  현재 상태 확인 (유틸리티)               │
└────────────────────────────────────────────────────────────────────┘
```

---

## ⚡ Quick Flow (< 2시간)

**용도**: 버그 수정, 작은 UI 변경, 단순 기능 추가

```bash
# Quick Flow는 worktree 없이 main에서 직접 작업
작업 수행 → make test → /commit-push-pr
```

- Feature Spec 불필요
- `current-task.md`에 간략히 기록
- 단일 에이전트로 해결 가능해야 함

---

## 📋 Standard Flow (1-3일)

**용도**: 중간 규모 기능, 새 화면, API 엔드포인트 추가

### 수동 모드 (기존)
```bash
/start-feature 018-feature-name     # worktree 생성
/handoff                            # → PLANNING (feature-planner)
/handoff                            # → IMPLEMENTATION (backend + frontend 병렬)
/handoff                            # → INTEGRATION (integrator)
/handoff                            # → TESTING (tester)
/commit-push-pr                     # → PR 생성 및 완료
```

### 자동 모드 (권장)
```bash
/start-feature 018-feature-name     # worktree 생성
/handoff                            # → PLANNING (feature-planner)
# 기획 검토 후...
/auto-pipeline                      # → IMPLEMENTATION ~ TESTING 자동 진행
/commit-push-pr                     # → PR 생성 및 완료
```

**필수 산출물**: Feature Spec, 구현 코드, 테스트
**상태 추적**: `workflow-state.md` 업데이트 필수

---

## 🏗️ Full Flow (1주+)

**용도**: 시스템 전반 변경, 새 도메인 추가, 대규모 리팩토링

### 자동 모드 (권장)
```bash
/start-feature 018-feature-name
/handoff                            # PLANNING (feature-planner)
# 기획 검토 후...
/auto-pipeline                      # IMPLEMENTATION ~ TESTING 자동 진행
/commit-push-pr
```

### 수동 모드
```bash
/start-feature 018-feature-name
/handoff  # PLANNING (feature-planner)
/handoff  # IMPLEMENTATION (backend + frontend 병렬)
/handoff  # INTEGRATION
/handoff  # TESTING (tester - 전략 수립 포함)
/commit-push-pr
```

**필수 산출물**: Feature Spec, 구현 코드, 테스트 전략, QA 리포트

---

## Phase 정의

| Phase | 설명 | 담당 에이전트 |
|-------|------|--------------|
| PLANNING | 기획 + 설계 | feature-planner |
| IMPLEMENTATION | 구현 중 | fastapi-backend, frontend-senior-react (병렬) |
| INTEGRATION | API 연동 중 | integrator |
| TESTING | 테스트 + QA | tester |
| QA_FIX | 버그 수정 중 | 해당 dev 또는 problem-solver |
| DONE | 완료 | - |

---

## 워크플로우 다이어그램

```
┌────────────────────────────────────────────────────────────────────┐
│                    SIGNAL FLARE WORKFLOW                           │
├────────────────────────────────────────────────────────────────────┤
│                                                                    │
│  /start-feature 018-feature-name                                   │
│       │                                                            │
│       ▼                                                            │
│  /handoff  ──► PLANNING ──► feature-planner 호출                   │
│       │              │                                             │
│       │              └─► Feature Spec 생성                         │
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

📌 핵심: /handoff 한 번 실행 = Phase 전환 + 상태 업데이트 + 에이전트 자동 호출
```

---

## 상태 추적 원칙

| Track | 추적 방법 |
|-------|----------|
| ⚡ Quick | `current-task.md`에 간략히 |
| 📋 Standard | `workflow-state.md` 업데이트 |
| 🏗️ Full | `workflow-state.md` + Feature Spec frontmatter |

---

## Feature Spec Frontmatter

```yaml
---
spec_id: "018"
title: "Feature Name"
track: "standard"  # quick | standard | full
phase: "IMPLEMENTATION"
steps_completed:
  - "planning"
current_agent: "frontend-senior-react"
---
```

---

## 에이전트 완료 체크리스트

각 에이전트는 작업 완료 시:

- [ ] `workflow-state.md` Agent Status 업데이트
- [ ] Feature Spec의 Implementation Checklist 체크
- [ ] 다음 에이전트 호출 또는 Phase 전환 명시

---

## Agent Quick Reference

| 상황 | 에이전트 | Phase |
|------|---------|-------|
| 새 기능 기획/설계 | feature-planner | PLANNING |
| Backend API 구현 | fastapi-backend | IMPLEMENTATION |
| Frontend 화면 구현 | frontend-senior-react | IMPLEMENTATION |
| Mock → Real API | integrator | INTEGRATION |
| 테스트 작성 + QA | tester | TESTING |
| 버그 (원인 불명) | problem-solver | Any |

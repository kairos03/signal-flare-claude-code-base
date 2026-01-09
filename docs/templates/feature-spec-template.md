# Feature Spec: [Feature Name]

> **Spec ID**: XXX
> **Created**: YYYY-MM-DD
> **Author**: feature-planner
> **Track**: Quick / Standard / Full

---

## 1. Overview

### 1.1 Problem
**왜 이 기능이 필요한가?**

- 현재 상황:
- 사용자 페인포인트:
- 해결하지 않으면:

### 1.2 Success Criteria
- [ ] 사용자가 [행동]을 할 수 있다
- [ ] [결과]가 [조건]을 만족한다

### 1.3 Appetite
| 항목 | 내용 |
|------|------|
| **Track** | Quick (< 2시간) / Standard (1-3일) / Full (1주+) |
| **Priority** | P0 (필수) / P1 (높음) / P2 (중간) / P3 (낮음) |

### 1.4 No-gos (명확히 제외)
- ❌ [제외 항목 1] - 이유:
- ❌ [제외 항목 2] - 이유:

### 1.5 Rabbit Holes (주의할 함정)
- ⚠️ [복잡해질 수 있는 부분 1]
- ⚠️ [복잡해질 수 있는 부분 2]

---

## 2. User Experience

### 2.1 User Flow

```mermaid
flowchart TD
    A[시작점] --> B{조건 분기}
    B -->|Yes| C[화면 A]
    B -->|No| D[화면 B]
    C --> E[완료]
    D --> E
```

### 2.2 Screen List

| Screen | URL | 진입 조건 | 이탈 경로 |
|--------|-----|----------|----------|
| [화면명] | /path | [조건] | [다음 화면들] |

### 2.3 Screen Specs

#### Screen: [화면명]
**URL**: `/path`

**Layout**:
```
┌─────────────────────────────────────┐
│ [Header]                            │
├─────────────────────────────────────┤
│                                     │
│  [Main Content Area]                │
│                                     │
│  ┌─────────┐  ┌─────────┐          │
│  │ Card 1  │  │ Card 2  │          │
│  └─────────┘  └─────────┘          │
│                                     │
│  [Primary Button]  [Secondary Btn]  │
└─────────────────────────────────────┘
```

**Components**:
| Element | Ant Design Component | Props |
|---------|---------------------|-------|
| [요소명] | [컴포넌트] | [주요 props] |

**States** (모든 상태 필수 정의):
| State | 조건 | UI 표현 |
|-------|------|--------|
| Default | 정상 데이터 로드 완료 | [설명] |
| Loading | 데이터 로딩 중 | Skeleton / Spin |
| Empty | 데이터 0건 | Empty 컴포넌트 + [메시지] |
| Error | API 실패 | Alert + 재시도 버튼 |
| Partial | 일부만 로드 | [설명] |

**Interactions**:
| Trigger | Action | Result |
|---------|--------|--------|
| [버튼] 클릭 | [API 호출] | [결과 화면/상태] |
| [입력] 변경 | [유효성 검사] | [피드백] |

---

## 3. Technical Design

### 3.1 Data Model

```
[ModelName]
├── id: Integer (PK)
├── field1: String (required, max 100)
├── field2: Integer (optional)
├── created_at: DateTime
└── updated_at: DateTime

Relationships:
- [ModelName] 1──* [OtherModel]
```

### 3.2 API Contract

#### [METHOD] /api/v1/[endpoint]

**Description**: [설명]

**Request**:
```json
{
  "field1": "string (required, max 100)",
  "field2": "number (optional)"
}
```

**Response (200)**:
```json
{
  "id": 1,
  "field1": "value",
  "created_at": "2024-01-15T09:00:00Z"
}
```

**Error Responses**:
| Status | Code | Message | 조건 |
|--------|------|---------|------|
| 400 | INVALID_INPUT | "field1 is required" | 필수값 누락 |
| 404 | NOT_FOUND | "Resource not found" | ID 없음 |
| 403 | FORBIDDEN | "Permission denied" | 권한 없음 |

### 3.3 TypeScript Interfaces

```typescript
// models/[feature].ts

// Request Types
export interface Create[Entity]Request {
  field1: string;
  field2?: number;
}

export interface Update[Entity]Request {
  field1?: string;
  field2?: number;
}

// Response Types
export interface [Entity]Response {
  id: number;
  field1: string;
  field2: number | null;
  createdAt: string;
  updatedAt: string;
}

export interface [Entity]ListResponse {
  items: [Entity]Response[];
  total: number;
}
```

### 3.4 Mock Data

```typescript
// mocks/[feature].ts

export const mock[Entity]: [Entity]Response = {
  id: 1,
  field1: "Sample value",
  field2: 100,
  createdAt: "2024-01-15T09:00:00Z",
  updatedAt: "2024-01-15T09:00:00Z"
};

export const mock[Entity]List: [Entity]ListResponse = {
  items: [mock[Entity]],
  total: 1
};
```

---

## 4. Test Scenarios

### 4.1 Happy Path Tests

```gherkin
Scenario: [시나리오명]
  Given [사전 조건]
  When [사용자 행동]
  Then [예상 결과]
```

### 4.2 Edge Case Tests

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| E1 | 데이터 없음 | 리스트가 비어있음 | 페이지 접근 | Empty 상태 표시 |
| E2 | 권한 없음 | 비로그인 상태 | 페이지 접근 | 로그인 페이지로 리다이렉트 |
| E3 | 최대값 초과 | field1에 101자 입력 | 저장 시도 | "최대 100자" 에러 |
| E4 | 네트워크 오류 | API 타임아웃 | 저장 시도 | Error 상태 + 재시도 버튼 |
| E5 | 동시 수정 | 다른 사용자가 수정 | 저장 시도 | 충돌 알림 |

### 4.3 Error Handling Tests

| Error Type | Trigger | Expected Behavior |
|------------|---------|-------------------|
| Validation Error | 잘못된 입력 | 필드별 에러 메시지 표시 |
| Network Error | 연결 실패 | "연결 오류" + 재시도 버튼 |
| Server Error (5xx) | 서버 장애 | "잠시 후 다시 시도" 메시지 |
| Auth Error (401) | 토큰 만료 | 로그인 페이지로 이동 |

---

## 5. Implementation Checklist

### Backend
- [ ] SQLAlchemy Model 생성
- [ ] Alembic Migration 생성
- [ ] Pydantic Schema 정의 (Create, Update, Response)
- [ ] Service 레이어 구현
- [ ] Router 엔드포인트 구현
- [ ] 기본 테스트 (happy path)

### Frontend
- [ ] TypeScript Interface 정의
- [ ] Mock Data 생성
- [ ] API Service 구현 (Mock 모드 지원)
- [ ] ViewModel Hook 구현
- [ ] View Component 구현
- [ ] 모든 상태 UI 구현 (loading/empty/error)

### Integration
- [ ] Mock → Real API 전환
- [ ] API Contract 검증
- [ ] E2E 스모크 테스트

### QA
- [ ] Happy path 테스트 완료
- [ ] Edge case 테스트 완료
- [ ] Error handling 테스트 완료

---

## 6. References

- Design System: `docs/design-system.md`
- API Spec: `docs/api-spec.md`
- Related Features: [링크]

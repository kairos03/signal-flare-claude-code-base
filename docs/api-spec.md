# Signal Flare API 명세서

## 목차

- [API 개요](#api-개요)
- [인증 방식](#인증-방식)
- [공통 응답 형식](#공통-응답-형식)
- [에러 코드](#에러-코드)
- [API 엔드포인트](#api-엔드포인트)
  - [헬스 체크](#헬스-체크)
  - [인증 (Authentication)](#인증-authentication)
  - [Organization 관리](#organization-관리)
  - [대시보드 (Dashboard)](#대시보드-dashboard)
  - [1:1 관리 (One-on-Ones)](#11-관리-one-on-ones)
  - [미팅 관리 (Meetings)](#미팅-관리-meetings)
- [데이터 모델](#데이터-모델)

---

## API 개요

**Base URL**: `/api/v1`

**Content-Type**: `application/json`

Signal Flare는 일대일 미팅 관리를 위한 RESTful API를 제공합니다. 이 API를 통해 사용자는 미팅 파트너와의 일대일 관계를 관리하고, 각 관계에 대한 미팅 기록을 생성하고 조회할 수 있습니다.

### 주요 기능

- 사용자 인증 및 회원가입
- 일대일 관계 (One-on-One) 관리
- 미팅 생성, 조회, 수정, 삭제
- 대시보드를 통한 오늘의 미팅 및 전체 현황 조회

---

## 인증 방식

### JWT Bearer Token

모든 보호된 엔드포인트는 JWT (JSON Web Token) 기반 인증을 사용합니다.

**인증 헤더 형식**:

```
Authorization: Bearer <access_token>
```

**토큰 획득 방법**:

1. `/api/v1/auth/register` - 회원가입 시 자동으로 토큰 발급
2. `/api/v1/auth/login` - 로그인 시 토큰 발급

**토큰 만료**: 설정에 따라 다르며, 만료 시 재로그인 필요

**인증이 필요한 엔드포인트**:

- `/api/v1/auth/me` - 현재 사용자 정보 조회
- `/api/v1/dashboard` - 대시보드
- `/api/v1/one-on-ones/*` - 모든 1:1 관련 엔드포인트
- `/api/v1/meetings/*` - 모든 미팅 관련 엔드포인트

---

## 공통 응답 형식

### 성공 응답

```json
{
  "data": {...}
}
```

### 에러 응답

```json
{
  "detail": "Error message"
}
```

---

## 에러 코드

| HTTP 코드 | 설명                                   |
| --------- | -------------------------------------- |
| 200       | 요청 성공                              |
| 201       | 생성 성공                              |
| 204       | 성공 (응답 본문 없음)                  |
| 400       | 잘못된 요청 (Bad Request)              |
| 401       | 인증 실패 (Unauthorized)               |
| 404       | 리소스를 찾을 수 없음 (Not Found)      |
| 422       | 유효성 검증 실패 (Validation Error)    |
| 500       | 서버 내부 오류 (Internal Server Error) |

---

## API 엔드포인트

### 헬스 체크

#### GET /health

**설명**: 서버 상태 확인

**인증 필요**: ❌

**응답**:

```json
{
  "status": "healthy"
}
```

---

### 인증 (Authentication)

#### POST /api/v1/auth/register

**설명**: 신규 사용자 회원가입 및 자동 로그인

**인증 필요**: ❌

**요청 본문**:

```json
{
  "email": "user@example.com",
  "password": "strongPassword123!",
  "name": "John Doe"
}
```

**요청 필드**:

| 필드     | 타입   | 필수 | 제약 조건          | 설명                   |
| -------- | ------ | ---- | ------------------ | ---------------------- |
| email    | string | ✅   | 유효한 이메일 형식 | 사용자 이메일 (고유값) |
| password | string | ✅   | 최소 8자           | 비밀번호               |
| name     | string | ✅   | 1-100자            | 사용자 이름            |

**성공 응답** (201):

```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "token_type": "bearer",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "name": "John Doe",
    "created_at": "2024-01-15T10:30:00Z",
    "updated_at": "2024-01-15T10:30:00Z"
  }
}
```

**에러 응답**:

- `400`: 이메일이 이미 등록됨
- `422`: 유효성 검증 실패

---

#### POST /api/v1/auth/login

**설명**: 이메일/비밀번호로 로그인

**인증 필요**: ❌

**요청 본문**:

```json
{
  "email": "user@example.com",
  "password": "strongPassword123!"
}
```

**요청 필드**:

| 필드     | 타입   | 필수 | 설명          |
| -------- | ------ | ---- | ------------- |
| email    | string | ✅   | 사용자 이메일 |
| password | string | ✅   | 비밀번호      |

**성공 응답** (200):

```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "token_type": "bearer",
  "user": {
    "id": 1,
    "email": "user@example.com",
    "name": "John Doe",
    "created_at": "2024-01-15T10:30:00Z",
    "updated_at": "2024-01-15T10:30:00Z"
  }
}
```

**에러 응답**:

- `401`: 이메일 또는 비밀번호 불일치

---

#### POST /api/v1/auth/login/form

**설명**: OAuth2 호환 로그인 (Swagger UI용)

**인증 필요**: ❌

**요청 본문** (form-data):

```
username: user@example.com
password: strongPassword123!
```

**참고**: `username` 필드에 이메일 주소를 입력해야 합니다.

**성공 응답** (200):

```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "token_type": "bearer"
}
```

---

#### GET /api/v1/auth/me

**설명**: 현재 인증된 사용자 정보 조회

**인증 필요**: ✅

**응답** (200):

```json
{
  "id": 1,
  "email": "user@example.com",
  "name": "John Doe",
  "created_at": "2024-01-15T10:30:00Z",
  "updated_at": "2024-01-15T10:30:00Z"
}
```

**에러 응답**:

- `401`: 인증 실패 (토큰 없음 또는 유효하지 않음)

---

## 보안 고려사항

1. **인증**: 모든 보호된 엔드포인트는 유효한 JWT 토큰 필요
2. **권한 검증**: 사용자는 자신의 리소스만 접근 가능 (user_id 검증)
3. **비밀번호**: bcrypt 등 안전한 해싱 알고리즘 사용
4. **HTTPS**: 프로덕션 환경에서 필수
5. **입력 검증**: Pydantic을 통한 자동 검증
6. **SQL Injection 방지**: SQLAlchemy ORM 사용

---

## API 버전 관리

현재 버전: **v1**

Base URL: `/api/v1`

향후 API 변경 시 하위 호환성을 위해 새로운 버전 경로 생성 예정 (예: `/api/v2`)


---

**작성일**: 2024-01-15
**API 버전**: v1

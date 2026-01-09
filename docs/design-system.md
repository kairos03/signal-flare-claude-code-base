# Signal Flare - UI/UX 디자인 시스템

## 목차
1. [디자인 원칙](#1-디자인-원칙)
2. [컬러 시스템](#2-컬러-시스템)
3. [타이포그래피](#3-타이포그래피)
4. [스페이싱 시스템](#4-스페이싱-시스템)
5. [컴포넌트 스타일 가이드](#5-컴포넌트-스타일-가이드)
6. [화면별 레이아웃 가이드](#6-화면별-레이아웃-가이드)
7. [페이지 헤더 디자인 시스템](#7-페이지-헤더-디자인-시스템)
8. [에디터 UI 디자인](#8-에디터-ui-디자인)
9. [Ant Design 테마 설정](#9-ant-design-테마-설정)
10. [테이블 및 필터 UI 디자인 시스템](#10-테이블-및-필터-ui-디자인-시스템)

---

## 1. 디자인 원칙

### 1.1 핵심 가치
- **효율성 우선**: 키보드 중심 워크플로우, 빠른 정보 접근
- **명확성**: 정보 계층 구조가 명확하고 직관적
- **일관성**: 예측 가능한 인터랙션 패턴
- **집중력 지원**: 불필요한 시각적 요소 최소화, 콘텐츠에 집중

### 1.2 사용자 경험 목표
- 3초 이내에 원하는 미팅 시리즈 찾기
- 미팅 노트 작성 중 방해 요소 없음
- 액션 아이템을 한눈에 파악 가능
- 마크다운 친화적 편집 환경

---

## 2. 컬러 시스템

### 2.1 Primary Colors
```
Primary (브랜드 메인)
- Primary 500: #1677FF (Ant Design Blue-6)
  용도: 주요 액션 버튼, 링크, 선택된 항목

- Primary 600: #0958D9 (Blue-7)
  용도: Primary 호버 상태

- Primary 400: #4096FF (Blue-5)
  용도: Primary 포커스 링

- Primary 100: #E6F4FF (Blue-1)
  용도: Primary 배경, 선택된 영역 하이라이트
```

### 2.2 Neutral Colors (그레이스케일)
```
Background
- Gray 0: #FFFFFF
  용도: 기본 배경, 카드 배경

Surface
- Gray 50: #FAFAFA
  용도: 서브 배경, 사이드바, 입력 필드 배경

Borders
- Gray 200: #F0F0F0
  용도: 주요 경계선, 구분선

- Gray 300: #D9D9D9
  용도: 입력 필드 테두리, 카드 테두리

Text
- Gray 900: #000000 (85% opacity = rgba(0,0,0,0.85))
  용도: 주요 텍스트, 제목

- Gray 700: #000000 (65% opacity = rgba(0,0,0,0.65))
  용도: 보조 텍스트, 설명

- Gray 500: #000000 (45% opacity = rgba(0,0,0,0.45))
  용도: 비활성 텍스트, 플레이스홀더
```

### 2.3 Semantic Colors
```
Success (완료, 성공)
- Success 500: #52C41A (Green-6)
  용도: 완료 체크박스, 성공 메시지
- Success 100: #F6FFED (Green-1)
  용도: 성공 알림 배경

Warning (경고, 주의)
- Warning 500: #FAAD14 (Gold-6)
  용도: 경고 메시지, 미완료 액션 강조
- Warning 100: #FFFBE6 (Gold-1)
  용도: 경고 배너 배경

Error (에러, 삭제)
- Error 500: #FF4D4F (Red-5)
  용도: 에러 메시지, 삭제 버튼
- Error 100: #FFF2F0 (Red-1)
  용도: 에러 배경

Info (정보)
- Info 500: #1677FF (Blue-6, Primary와 동일)
  용도: 정보성 알림, 툴팁
- Info 100: #E6F4FF (Blue-1)
  용도: 정보 배너 배경
```

### 2.4 에디터 전용 컬러
```
Editor Background
- #FFFFFF: 기본 에디터 배경
- #FAFAFA: 비활성/읽기 모드 배경

Code Block
- Background: #F5F5F5 (Gray-4)
- Border: #D9D9D9 (Gray-5)
- Text: #262626 (Gray-9)

Checkbox
- Unchecked: Border #D9D9D9, Background transparent
- Checked: Border #52C41A, Background #52C41A, Checkmark #FFFFFF
- Hover: Border #1677FF

Selection
- #B7EB8F (Green-3, 50% opacity): 마우스 드래그 선택 영역
```

### 2.5 접근성 체크
- 주요 텍스트(Gray 900) / 흰 배경: 13.4:1 (AAA)
- 보조 텍스트(Gray 700) / 흰 배경: 7.1:1 (AAA)
- Primary 버튼 텍스트(White) / Primary 500: 4.6:1 (AA)
- Error 텍스트(Red-5) / 흰 배경: 4.5:1 (AA)

---

## 3. 타이포그래피

### 3.1 폰트 패밀리
```
Primary: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif
Monospace: 'SF Mono', 'Consolas', 'Monaco', 'Courier New', monospace
```

### 3.2 타이포그래피 스케일
```
Heading 1
- Size: 38px
- Weight: 600 (Semibold)
- Line Height: 1.2 (46px)
- Letter Spacing: -0.5px
- 용도: 페이지 주 제목 (로그인 타이틀 등)

Heading 2
- Size: 30px
- Weight: 600
- Line Height: 1.3 (39px)
- Letter Spacing: -0.3px
- 용도: 섹션 제목 (대시보드 "나의 1:1 미팅")

Heading 3
- Size: 24px
- Weight: 600
- Line Height: 1.4 (34px)
- Letter Spacing: 0
- 용도: 카드 제목, 서브 섹션 제목

Heading 4
- Size: 20px
- Weight: 600
- Line Height: 1.4 (28px)
- Letter Spacing: 0
- 용도: 모달 제목, 폼 그룹 제목

Body Large
- Size: 16px
- Weight: 400 (Regular)
- Line Height: 1.6 (26px)
- Letter Spacing: 0
- 용도: 에디터 본문, 강조 설명 텍스트

Body (기본)
- Size: 14px
- Weight: 400
- Line Height: 1.6 (22px)
- Letter Spacing: 0
- 용도: 기본 UI 텍스트, 폼 레이블, 버튼 텍스트

Body Small
- Size: 13px
- Weight: 400
- Line Height: 1.5 (20px)
- Letter Spacing: 0
- 용도: 보조 정보, 카드 내 메타 정보

Caption
- Size: 12px
- Weight: 400
- Line Height: 1.5 (18px)
- Letter Spacing: 0
- 용도: 힌트 텍스트, 시간 표시, 카운터
```

### 3.3 에디터 내 타이포그래피
```
Editor H1
- Size: 32px
- Weight: 700
- Line Height: 1.3 (42px)
- Margin Bottom: 16px

Editor H2
- Size: 24px
- Weight: 600
- Line Height: 1.4 (34px)
- Margin Bottom: 12px

Editor H3
- Size: 18px
- Weight: 600
- Line Height: 1.5 (27px)
- Margin Bottom: 8px

Editor Paragraph
- Size: 16px
- Weight: 400
- Line Height: 1.75 (28px)
- Margin Bottom: 12px

Editor List Item
- Size: 16px
- Weight: 400
- Line Height: 1.75 (28px)
- Padding Left: 24px (들여쓰기)
```

---

## 4. 스페이싱 시스템

### 4.1 스페이싱 토큰

#### 기본 스케일 (8px 배수 시스템)
```
xs:  4px   (0.25rem)  - 아이콘과 텍스트 사이, 최소 간격
sm:  8px   (0.5rem)   - 버튼 내부 패딩 세로, 리스트 아이템 간격
md:  16px  (1rem)     - 카드 내부 패딩, 섹션 간격, 폼 요소 간격
lg:  24px  (1.5rem)   - 큰 섹션 간격, 페이지 여백
xl:  32px  (2rem)     - 주요 영역 구분, 헤더 하단 여백
2xl: 48px  (3rem)     - 페이지 상단 여백 (Auth 페이지)
3xl: 64px  (4rem)     - 특수한 큰 간격 (Landing)
```

#### CSS Variable 정의
```css
/* frontend/src/styles/variables.css */
:root {
  --spacing-xs: 4px;
  --spacing-sm: 8px;
  --spacing-md: 16px;
  --spacing-lg: 24px;
  --spacing-xl: 32px;
  --spacing-2xl: 48px;
  --spacing-3xl: 64px;

  /* Meeting Editor - Inline Title (Pitch 018) */
  --meeting-title-font-size: 28px;
  --meeting-title-font-weight: 600;
  --meeting-title-line-height: 1.3;
  --meeting-title-color: rgba(0, 0, 0, 0.85);
  --meeting-title-placeholder-color: rgba(0, 0, 0, 0.25);
  --meeting-title-hover-bg: #fafafa;

  /* Meeting Editor - Metadata Row (Pitch 018) */
  --meeting-metadata-font-size: 14px;
  --meeting-metadata-color: rgba(0, 0, 0, 0.65);
  --meeting-metadata-gap: 16px;
  --meeting-metadata-margin-bottom: 16px;

  /* Meeting Editor - Compact Header (Pitch 018) */
  --meeting-header-height: 48px;
  --meeting-header-padding: 0 24px;
  --meeting-header-border-bottom: 1px solid #f0f0f0;
  --meeting-header-gap: 12px;

  /* Meeting Editor - Divider (Pitch 018) */
  --meeting-divider-color: #f0f0f0;
  --meeting-divider-margin: 16px 0;

  /* Meeting Editor - Layout (Pitch 018) */
  --meeting-content-max-width: 800px;
  --meeting-spacing-vertical: 24px;
}
```

#### 사용 예시
```css
/* ✅ 올바른 사용 */
.page-container {
  padding: var(--spacing-lg);  /* 24px */
}

.section-header {
  margin-bottom: var(--spacing-xl);  /* 32px */
}

/* ❌ 피해야 할 사용 */
.page-container {
  padding: 24px;  /* CSS Variable 사용 권장 */
}

/* Inline style 사용 금지 */
<div style={{ marginBottom: 24 }}>  /* ❌ */
```

### 4.2 레이아웃 그리드

#### 컨테이너 너비 규격
```
표준 페이지 컨테이너: 1280px
  적용 대상:
  - Dashboard
  - MeetingEditor
  - ActionItemDashboard
  - OrganizationSettings
  - MemberManagement
  - Home

넓은 레이아웃 컨테이너: 1600px
  적용 대상:
  - OneOnOneDetail (2-Column 레이아웃)

인증 페이지 카드: 400px
  적용 대상:
  - Login
  - SignupTypeSelection
  - NewOrgSignup
  - InviteSignup

Gutter: 24px (좌우 여백)
```

#### 구현 가이드
```css
/* 표준 페이지 - 반드시 page-container 클래스 사용 */
.page-container {
  max-width: var(--container-max-width);  /* 1280px */
  padding: var(--spacing-lg);              /* 24px */
  margin: 0 auto;
}

/* 넓은 레이아웃 - page-container-wide 클래스 사용 */
.page-container-wide {
  max-width: var(--container-max-width-wide);  /* 1600px */
  padding: var(--spacing-lg);
  margin: 0 auto;
}

/* ❌ 잘못된 사용 - 하드코딩 금지 */
.dashboard-container {
  max-width: 1200px;  /* 디자인 시스템과 불일치 */
}

/* ✅ 올바른 사용 - CSS Variable 사용 */
.dashboard-container {
  max-width: var(--container-max-width);  /* 1280px */
}
```

#### Breakpoints
```
- Mobile: 0 ~ 767px (향후 확장)
- Tablet: 768px ~ 1023px (향후 확장)
- Desktop: 1024px 이상 (MVP 타겟)
```

### 4.3 컴포넌트 간격 규칙

#### 페이지 컨테이너
```
Desktop (1024px+):
- Page padding: 24px (lg)
- Max width: 1280px (일반) / 1600px (넓은 레이아웃)

Mobile (< 768px):
- Page padding: 16px (md)
```

#### 폼 요소
```
- Label과 Input 사이: 8px (sm)
- Input 간 세로 간격: 16px (md)
- 폼 그룹 간격: 24px (lg)
- Submit 버튼 상단 여백: 24px (lg)
```

#### 카드
```
카드 내부 패딩:
- 일반 카드: 16px (md) - Ant Design small
- 강조 카드: 20px ~ 24px (lg)
- 모달/큰 카드: 24px (lg)

카드 간 간격:
- Grid 간격: 16px (md)
- 섹션 간격: 24px (lg)
```

#### 리스트
```
- 리스트 아이템 세로 간격: 8px (sm)
- 리스트와 다른 요소 간격: 16px (md)
- 리스트 아이템 내부 패딩: 12px ~ 16px (md)
```

#### 섹션
```
- 페이지 타이틀 → 컨텐츠: 24px (lg)
- 섹션 제목 → 컨텐츠: 16px (md)
- 섹션 간 구분: 32px (xl)
```

### 4.4 반응형 Spacing

#### Mobile First 접근
```css
/* 기본 (Mobile) */
.page-container {
  padding: var(--spacing-md);  /* 16px */
}

.section-gap {
  margin-bottom: var(--spacing-lg);  /* 24px */
}

/* Tablet (768px+) */
@media (min-width: 768px) {
  .page-container {
    padding: var(--spacing-lg);  /* 24px */
  }

  .section-gap {
    margin-bottom: var(--spacing-xl);  /* 32px */
  }
}

/* Desktop (1024px+) */
@media (min-width: 1024px) {
  .page-container {
    padding: var(--spacing-lg) var(--spacing-xl);  /* 24px 32px */
  }
}
```

### 4.5 공통 유틸리티 클래스

#### Spacing Utilities
```css
/* Margin Bottom */
.mb-xs { margin-bottom: var(--spacing-xs); }  /* 4px */
.mb-sm { margin-bottom: var(--spacing-sm); }  /* 8px */
.mb-md { margin-bottom: var(--spacing-md); }  /* 16px */
.mb-lg { margin-bottom: var(--spacing-lg); }  /* 24px */
.mb-xl { margin-bottom: var(--spacing-xl); }  /* 32px */

/* Margin Top */
.mt-xs { margin-top: var(--spacing-xs); }
.mt-sm { margin-top: var(--spacing-sm); }
.mt-md { margin-top: var(--spacing-md); }
.mt-lg { margin-top: var(--spacing-lg); }
.mt-xl { margin-top: var(--spacing-xl); }

/* Padding */
.p-xs { padding: var(--spacing-xs); }
.p-sm { padding: var(--spacing-sm); }
.p-md { padding: var(--spacing-md); }
.p-lg { padding: var(--spacing-lg); }
.p-xl { padding: var(--spacing-xl); }

/* Gap (for flex/grid) */
.gap-xs { gap: var(--spacing-xs); }
.gap-sm { gap: var(--spacing-sm); }
.gap-md { gap: var(--spacing-md); }
.gap-lg { gap: var(--spacing-lg); }
```

#### Layout Utilities
```css
/* Page Containers */
.page-container {
  padding: var(--spacing-lg);
  max-width: 1280px;
  margin: 0 auto;
}

.page-container-wide {
  padding: var(--spacing-lg);
  max-width: 1600px;
  margin: 0 auto;
}

/* Auth Pages */
.auth-page-container {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  background-color: var(--color-bg-layout);
  padding: var(--spacing-2xl) var(--spacing-md);
}

@media (max-width: 767px) {
  .auth-page-container {
    padding: var(--spacing-xl) var(--spacing-md);
  }
}

/* Section Spacing */
.section-header {
  margin-bottom: var(--spacing-lg);
}

.section-content {
  margin-bottom: var(--spacing-xl);
}
```

---

## 5. 컴포넌트 스타일 가이드

### 5.1 버튼
```
[Primary 버튼]
용도: 주요 액션 (생성하기, 로그인, 저장)
크기:
  - Large: Height 40px, Padding 15px 32px, Font 16px
  - Medium: Height 32px, Padding 8px 16px, Font 14px
  - Small: Height 24px, Padding 4px 12px, Font 14px

상태:
  - Default: Background #1677FF, Text #FFFFFF, Border none, Border Radius 6px
  - Hover: Background #0958D9, Box Shadow 0 2px 4px rgba(0,0,0,0.1)
  - Active: Background #0958D9, Scale 0.98
  - Focus: Outline 2px solid #4096FF, Outline Offset 2px
  - Loading: Background #1677FF, Icon 회전 애니메이션, Text 유지
  - Disabled: Background #F5F5F5, Text #00000040, Cursor not-allowed

키보드 접근성: Tab으로 포커스, Enter/Space로 실행
```

```
[Secondary 버튼]
용도: 보조 액션 (취소, 돌아가기)
크기: Primary와 동일

상태:
  - Default: Background #FFFFFF, Text #000000D9, Border 1px solid #D9D9D9
  - Hover: Border Color #1677FF, Text #1677FF
  - Active: Background #FAFAFA
  - Focus: Outline 2px solid #4096FF
  - Disabled: Background #FAFAFA, Text #00000040, Border #F0F0F0
```

```
[Text 버튼]
용도: 링크형 액션 (회원가입, 더 보기)
크기: Height auto, Padding 4px 0

상태:
  - Default: Text #1677FF, Background transparent
  - Hover: Text #0958D9, Underline
  - Active: Text #0958D9
  - Focus: Outline 2px solid #4096FF, Border Radius 4px
```

```
[Danger 버튼]
용도: 삭제, 위험한 액션
크기: Primary와 동일

상태:
  - Default: Background #FF4D4F, Text #FFFFFF
  - Hover: Background #CF1322
  - Active: Background #CF1322
  - Focus: Outline 2px solid #FFA39E
```

### 5.2 입력 필드
```
[Text Input]
용도: 이메일, 이름, 검색어 입력
크기:
  - Large: Height 40px, Padding 11px 11px, Font 16px
  - Medium: Height 32px, Padding 7px 11px, Font 14px

상태:
  - Default:
    Background #FFFFFF
    Border 1px solid #D9D9D9
    Border Radius 6px
    Placeholder Color #00000040
  - Focus:
    Border Color #1677FF
    Box Shadow 0 0 0 2px rgba(22,119,255,0.1)
  - Error:
    Border Color #FF4D4F
    Box Shadow 0 0 0 2px rgba(255,77,79,0.1)
  - Disabled:
    Background #F5F5F5
    Border Color #D9D9D9
    Cursor not-allowed

레이블:
  - 필수 필드: 레이블 뒤 "*" 빨간색 표시
  - 에러 메시지: 필드 하단 4px 간격, Color #FF4D4F, Font 12px

키보드 접근성: Tab으로 이동, Esc로 포커스 해제
터치 타겟: 최소 40px 높이 (Large 사용 권장)
```

```
[Search Input]
용도: 검색창
특징: 좌측 돋보기 아이콘, 우측 Clear 버튼(입력 시)

상태:
  - Default: Icon Color #00000040, Border #D9D9D9
  - Focus: Icon Color #1677FF, Border #1677FF
  - With Value: 우측에 X 버튼 표시 (클릭 시 입력 초기화)
```

### 5.3 체크박스
```
[Checkbox]
용도: 액션 아이템, 동의 체크
크기: 16x16px (클릭 영역 44x44px)

상태:
  - Unchecked:
    Border 1px solid #D9D9D9
    Background transparent
    Border Radius 2px
  - Checked:
    Background #1677FF
    Border #1677FF
    Checkmark #FFFFFF (두께 2px)
  - Hover (Unchecked): Border #1677FF
  - Hover (Checked): Background #0958D9
  - Focus: Outline 2px solid #4096FF, Outline Offset 2px
  - Disabled: Background #F5F5F5, Border #D9D9D9

레이블: 체크박스 우측 8px 간격, Font 14px, Line Height 22px
클릭 영역: 레이블 포함 전체 영역 클릭 가능

키보드 접근성: Space로 토글
```

```
[에디터 내 Checkbox]
용도: 미팅 노트 액션 아이템
특징:
  - 크기 18x18px (에디터 폰트에 맞춰 더 큼)
  - Unchecked: Border #D9D9D9
  - Checked: Background #52C41A, Checkmark #FFFFFF
  - Strikethrough: 체크 시 텍스트에 취소선 자동 적용
```

### 5.4 카드
```
[Dashboard Card]
용도: 대시보드 미팅 시리즈 카드
크기: Width 320px (고정), Height auto
레이아웃: 2열 그리드 (간격 16px)

스타일:
  - Background #FFFFFF
  - Border 1px solid #F0F0F0
  - Border Radius 8px
  - Padding 16px
  - Box Shadow: 0 1px 2px rgba(0,0,0,0.04)

상태:
  - Hover:
    Border Color #D9D9D9
    Box Shadow 0 4px 12px rgba(0,0,0,0.08)
    Cursor pointer
  - Active: Transform scale(0.99)

구성:
  ┌────────────────────┐
  │ 이준호와의 1:1     │  ← H3, 24px
  │                    │
  │ 반복: 매주         │  ← Body Small, Gray 700
  │ 최근: 2024.01.15   │  ← Body Small, Gray 700
  │ 미완료: 3개        │  ← Body Small, Warning 500
  │                    │
  │ [노트 보기]        │  ← Secondary 버튼
  └────────────────────┘
```

```
[Content Card]
용도: 미팅 시리즈 상세 페이지 헤더
크기: Width 100%, Height auto

스타일:
  - Background #FAFAFA
  - Border 1px solid #F0F0F0
  - Border Radius 8px
  - Padding 20px 24px
```

### 5.5 모달
```
[Modal]
용도: 미팅 시리즈 생성, 삭제 확인 등

오버레이:
  - Background rgba(0,0,0,0.45)
  - Backdrop Blur 2px (optional, 성능 고려)

모달 박스:
  - Width 520px (고정)
  - Max Height 80vh (스크롤 가능)
  - Background #FFFFFF
  - Border Radius 8px
  - Box Shadow 0 6px 16px rgba(0,0,0,0.12)
  - Padding:
    Header 16px 24px
    Body 24px
    Footer 16px 24px

구조:
  ┌─────────────────────┐
  │ 제목            [X] │  ← Header (Border Bottom 1px solid #F0F0F0)
  ├─────────────────────┤
  │                     │
  │ 폼 내용             │  ← Body
  │                     │
  ├─────────────────────┤
  │   [취소] [확인]     │  ← Footer (Border Top 1px solid #F0F0F0)
  └─────────────────────┘

애니메이션:
  - Enter: Fade In + Scale from 0.9 to 1 (200ms ease-out)
  - Exit: Fade Out + Scale to 0.9 (150ms ease-in)

키보드 접근성:
  - Esc로 닫기
  - Tab으로 내부 요소 순환 (focus trap)
  - 열릴 때 첫 번째 입력 필드 자동 포커스
```

### 5.6 알림 배너
```
[Notification Banner]
용도: 자동 저장 성공, 에러 메시지, 정보 안내

위치: 화면 상단 고정 (Header 바로 아래)
크기: Width 100%, Height auto, Min Height 48px
레이아웃: Padding 12px 24px

타입별 스타일:
  [Success]
  - Background #F6FFED
  - Border Left 4px solid #52C41A
  - Icon: CheckCircle, Color #52C41A
  - Text: #262626

  [Error]
  - Background #FFF2F0
  - Border Left 4px solid #FF4D4F
  - Icon: CloseCircle, Color #FF4D4F
  - Text: #262626

  [Warning]
  - Background #FFFBE6
  - Border Left 4px solid #FAAD14
  - Icon: ExclamationCircle, Color #FAAD14
  - Text: #262626

  [Info]
  - Background #E6F4FF
  - Border Left 4px solid #1677FF
  - Icon: InfoCircle, Color #1677FF
  - Text: #262626

애니메이션:
  - Enter: Slide down from top (250ms ease-out)
  - Exit: Slide up + fade out (200ms ease-in)
  - Auto dismiss: 3초 후 자동 사라짐 (success/info만)
```

### 5.7 드롭다운
```
[Dropdown Menu]
용도: 사용자 메뉴, 설정 메뉴

트리거:
  - 사용자 이름 + ▼ 아이콘
  - Hover: Background #FAFAFA, Border Radius 4px
  - Focus: Outline 2px solid #4096FF

드롭다운 패널:
  - Background #FFFFFF
  - Border Radius 8px
  - Box Shadow 0 4px 12px rgba(0,0,0,0.15)
  - Padding 4px 0
  - Min Width 160px

메뉴 아이템:
  - Padding 8px 12px
  - Font 14px
  - Color #000000D9
  - Hover: Background #F5F5F5
  - Active: Background #E6F4FF

구분선:
  - Height 1px
  - Background #F0F0F0
  - Margin 4px 0
```

### 5.8 Organization 카드
```
[Organization Info Card]
용도: 초대 링크 가입 시 Organization 정보 표시 (Pitch #012)
크기: Width 100%, Auto Height
레이아웃: Flex row (아이콘 + 텍스트)

스타일:
  - Background: #E6F4FF (Primary 100)
  - Border: 1px solid #1677FF
  - Border Radius: 8px
  - Padding: 20px
  - Margin Bottom: 24px

구성:
  ┌─────────────────────────────────────┐
  │ [BuildingOutlined 40px]             │
  │ ACME Corp                           │  ← H3 (24px, Weight 600)
  │ 혁신적인 솔루션을 만드는 스타트업     │  ← Body Small (13px, Gray 700)
  │ 멤버 12명 · 초대자: 김민수          │  ← Caption (12px, Gray 500)
  └─────────────────────────────────────┘

  - Icon Color: #1677FF (Primary 500)
  - Icon 좌측 정렬, 텍스트 우측 8px 간격
```

### 5.9 멤버 리스트 아이템
```
[Member List Item]
용도: 멤버 선택 모달, 멤버 관리 리스트 (Pitch #012)
크기: Width 100%, Min Height 72px

상태:
  - Default:
    Background: transparent
    Border: 1px solid transparent
    Padding: 12px
    Border Radius: 6px

  - Hover:
    Background: #FAFAFA
    Border: 1px solid #D9D9D9
    Cursor: pointer

  - Selected:
    Background: #E6F4FF (Primary 100)
    Border: 1px solid #1677FF

  - Disabled (이미 1:1 존재):
    Background: #FFFBE6 (Warning 100)
    Border: 1px solid #FAAD14
    Cursor: not-allowed

구성:
  ┌─────────────────────────────────────┐
  │ [Avatar 48px] 이지영      [선택]    │  ← Avatar + Name (Body, Weight 600)
  │               Engineering Manager   │  ← Title (Body Small, Gray 700)
  │               * 이미 1:1 진행 중    │  ← Hint (Caption, Warning 500)
  └─────────────────────────────────────┘

  - Avatar: 48px, Left aligned
  - Name: 우측 8px 간격
  - Title: 줄바꿈, 8px 상단 간격
  - [선택] 버튼: Right aligned, Small size

키보드 접근성: Tab으로 포커스, Enter/Space로 선택
```

### 5.10 단계 표시기 (Steps)
```
[Step Indicator]
용도: 회원가입 2단계 폼 (Pitch #012)
크기: Width 100%, Height 32px

Ant Design Steps 커스터마이징:
  - Size: small
  - Current: 활성 단계 인덱스
  - Items: [{ title: "계정 정보" }, { title: "Organization 정보" }]

스타일:
  - 활성 단계 (process):
    Icon: 파란색 원 (#1677FF), 숫자 흰색
    Title: Color Primary 500, Weight 600
    연결선: Primary 500 (2px)

  - 완료 단계 (finish):
    Icon: Primary 500 배경, 체크마크 흰색
    Title: Color Gray 700, Weight 600
    연결선: Primary 500 (2px)

  - 대기 단계 (wait):
    Icon: Gray 300 원, 숫자 Gray 500
    Title: Color Gray 500, Weight 400
    연결선: Gray 300 (1px)

Margin Bottom: 24px (Steps와 Form 사이)
```

### 5.11 Inline Title Input (Meeting Editor)

> **Reference**: Pitch 018 - Meeting Editor UX Improvement

```
[Inline Title Input]
용도: Meeting Editor 제목 입력 (Notion-style)
구성: Ant Design Input with bordered={false}
특징: 평소에는 일반 텍스트처럼 보이고, 상호작용 시에만 입력 필드로 인식

크기:
  - Height: Auto (content-based)
  - Min Height: 36px
  - Width: 100%
  - Padding: 0 (no internal padding)
  - Margin Bottom: 12px

타이포그래피:
  - Font Size: 28px
  - Font Weight: 600 (Semibold)
  - Line Height: 1.3 (36.4px)
  - Color: rgba(0,0,0,0.85) (--color-text-base)

Placeholder:
  - Text: "Untitled Meeting"
  - Color: rgba(0,0,0,0.25) (--color-text-quaternary)
  - Font Style: Normal

상태별 스타일:

  Default (기본):
    - Border: none
    - Background: transparent
    - Cursor: text

  Hover (마우스 오버):
    - Background: #FAFAFA
    - Border Radius: 4px
    - Transition: 150ms ease

  Focus (포커스):
    - Background: #FAFAFA
    - Outline: none (no visible focus ring)
    - Cursor: text (blinking)

  Empty (빈 상태):
    - Placeholder 텍스트 표시
    - New Meeting일 경우 auto-focus

접근성:
  - aria-label: "Meeting title"
  - aria-required: "true"
  - Tab: Focusable
  - Enter: Move focus to notes editor
```

### 5.12 Metadata Row (Meeting Editor)

> **Reference**: Pitch 018 - Meeting Editor UX Improvement

```
[Metadata Row]
용도: Meeting Editor 메타데이터 (날짜 + 공개 범위) 한 줄 표시
구성: Date Display + Separator + Visibility Segmented

레이아웃:
  - Display: Flex row
  - Gap: 16px
  - Height: 32px (auto-fit to content)
  - Margin Bottom: 16px
  - Align Items: center

Date Display:
  - 구성: CalendarOutlined icon + DatePicker (borderless)
  - Font Size: 14px
  - Color: rgba(0,0,0,0.65) (secondary)
  - Cursor: pointer
  - Hover: Text underline + Primary 500 color
  - Click: DatePicker popover opens

Separator:
  - Character: "|"
  - Font Size: 14px
  - Color: rgba(0,0,0,0.25)
  - Margin: 0 8px

Visibility Segmented:
  - Component: Ant Design Segmented
  - Options: ["Public", "Private"]
  - Size: middle (Height 32px)
  - Width: Auto (~140px)
  - onChange: Immediate API call (no debounce)
```

### 5.13 Compact Header (Meeting Editor)

> **Reference**: Pitch 018 - Meeting Editor UX Improvement

```
[Compact Header]
용도: Meeting Editor 상단 헤더 (기존 ~80px → ~48px로 축소)
구성: Back Button + Save Status + More Menu + Save Button

레이아웃:
  - Height: 48px (fixed)
  - Padding: 0 24px
  - Background: #FFFFFF
  - Border Bottom: 1px solid #F0F0F0
  - Position: sticky (top: 0)
  - Z-Index: 10
  - Margin Bottom: 24px

  Layout: Flex row
    - justify-content: space-between
    - align-items: center

Left Section:
  - Back Button: Text button with ArrowLeftOutlined icon
  - Text: "Back to {otherPersonName}"

Right Section:
  - Save Status: SaveStatusIndicator (center)
  - More Button: MoreOutlined icon button (dropdown menu)
  - Save Button: Primary button with SaveOutlined icon
  - Gap: 12px between elements

Scroll 시 동작:
  - Sticky positioning 유지
  - Box Shadow 추가: 0 2px 4px rgba(0,0,0,0.08)
  - Transition: box-shadow 200ms ease
```

---

## 6. 화면별 레이아웃 가이드

### 6.1 로그인 / 회원가입 화면

#### 영역 구성
```
┌─────────────────────────────────┐
│                                 │
│         (중앙 정렬 영역)        │  ← Centered Box
│                                 │
│        [로고 + 타이틀]          │
│                                 │
│        [입력 폼]                │
│                                 │
│        [액션 버튼]              │
│                                 │
│        [하단 링크]              │
│                                 │
└─────────────────────────────────┘
```

#### 상세 레이아웃
```
페이지 배경: #FAFAFA
중앙 컨테이너:
  - Width: 400px (고정)
  - Vertical Center: 화면 높이 기준 중앙
  - Background: #FFFFFF
  - Border Radius: 12px
  - Box Shadow: 0 4px 12px rgba(0,0,0,0.08)
  - Padding: 48px 40px

로고 영역:
  - Logo: "Signal Flare" (H1, 38px)
  - Tagline: "1:1 미팅을 더 의미있게" (Body, Gray 700)
  - Text Align: Center
  - Margin Bottom: 32px

폼 영역:
  - 입력 필드 세로 간격: 16px
  - 버튼 상단 여백: 24px
  - 모든 입력 필드 Width: 100%
  - 입력 필드 크기: Large (40px)

하단 링크:
  - Margin Top: 24px
  - Text Align: Center
  - "아직 계정이 없으신가요?" (Gray 700) + "[회원가입]" (Primary Link)
```

#### 상태별 UI
```
[로딩 상태]
- 버튼: Loading spinner + "로그인 중..." 텍스트
- 모든 입력 필드 비활성화
- 배경 클릭 방지

[에러 상태]
- 해당 필드 하단에 에러 메시지 표시
- 필드 Border Color: #FF4D4F
- 에러 아이콘 표시 (우측)

[성공 상태]
- 즉시 대시보드로 리다이렉트
- 간단한 Fade 전환 효과
```

#### 접근성
- Tab 순서: 이메일 → 비밀번호 → 로그인 버튼 → 회원가입 링크
- 필드 레이블 명확히 연결 (for/id)
- Enter 키로 폼 제출 가능
- 에러 발생 시 스크린리더 알림

---

### 6.2 대시보드

#### 영역 구성
```
┌─────────────────────────────────────────────┐
│ [Header]                                    │  ← 고정 헤더
├─────────────────────────────────────────────┤
│ [Page Title + Action]                       │
├─────────────────────────────────────────────┤
│ [Search Bar]                                │
├─────────────────────────────────────────────┤
│                                             │
│ [Meeting Series Grid]                       │  ← 스크롤 영역
│                                             │
├─────────────────────────────────────────────┤
│ [Recent Action Items Section]              │
│                                             │
└─────────────────────────────────────────────┘
```

#### Header
```
높이: 64px (고정)
Background: #FFFFFF
Border Bottom: 1px solid #F0F0F0
Padding: 0 24px

레이아웃:
  [좌측] "Signal Flare" 로고 (H3, 24px, 클릭 시 대시보드)
  [우측] 사용자 이름 + 드롭다운 + "로그아웃" 버튼

사용자 드롭다운:
  - 이름: Body, Gray 900
  - 아이콘: UserOutlined
  - 메뉴: 설정, 로그아웃
```

#### Page Title + Action
```
Padding: 32px 24px 16px
Background: #FFFFFF

레이아웃:
  [좌측] "나의 1:1 미팅" (H2, 30px)
  [우측] [+ 새 미팅 시리즈 추가] Primary 버튼

간격: Flex justify-between
```

#### Search Bar
```
Padding: 0 24px 24px
Background: #FFFFFF

Input:
  - Width: 100%
  - Max Width: 600px (중앙 정렬 아님, 좌측 시작)
  - Placeholder: "🔍 미팅 시리즈 또는 내용 검색..."
  - Size: Large (40px)
```

#### Meeting Series Grid
```
Padding: 0 24px 24px
Background: #FAFAFA

그리드:
  - Display: Grid
  - Grid Template Columns: repeat(auto-fill, minmax(320px, 1fr))
  - Gap: 16px
  - 카드 최소 너비: 320px
  - 카드 최대 너비: 400px (자동 확장)

카드 내부 구조:
  ┌────────────────────┐
  │ 이준호와의 1:1     │  ← H3, 24px, Margin Bottom 12px
  │                    │
  │ 반복: 매주         │  ← Body Small, Gray 700, Line Height 20px
  │ 최근: 2024.01.15   │  ← Body Small, Gray 700
  │ 미완료: 3개        │  ← Body Small, Warning 500 (0개면 Success 500)
  │                    │
  │ [노트 보기] ────── │  ← Secondary 버튼, Margin Top 16px
  └────────────────────┘

  Padding: 16px
```

#### Recent Action Items Section
```
Padding: 24px
Background: #FFFFFF
Border Top: 1px solid #F0F0F0

섹션 타이틀:
  - "최근 미완료 액션 아이템" (H3, 24px)
  - 우측: "[전체 보기 →]" Text 버튼
  - Margin Bottom: 16px

액션 아이템 리스트:
  - 각 항목 높이: 32px
  - Padding: 8px 0
  - Hover: Background #FAFAFA

항목 구조:
  [Checkbox] 준호: 코드 리뷰 가이드 문서 작성하기    (01.15 미팅)
  └─ 8px ─┘ └────────── Flex 1 ────────────────┘  └─ 날짜 ─┘

  - Checkbox: 18px
  - 텍스트: Body, Gray 900
  - 날짜: Caption, Gray 500
```

#### 빈 상태
```
Grid 영역에 중앙 정렬 메시지:
  - Icon: Inbox (크기 64px, Gray 300)
  - 메시지: "아직 미팅 시리즈가 없습니다" (H3)
  - 서브텍스트: "첫 번째 1:1을 시작해보세요!" (Body, Gray 700)
  - 버튼: [+ 새 미팅 시리즈 추가] Primary 버튼
  - 세로 정렬: Center
  - Padding: 80px 0
```

#### 반응형 동작 (향후 확장)
```
Desktop (1024px+):
  - 그리드 2~3열

Tablet (768px ~ 1023px):
  - 그리드 2열
  - 헤더 패딩 축소

Mobile (< 768px):
  - 그리드 1열
  - Search Bar 고정 헤더
```

---

### 6.3 미팅 시리즈 상세 페이지

#### 영역 구성 (2-Column Layout)
```
┌─────────────────────────────────────────────┐
│ [Header]                                    │
├─────────────────────────────────────────────┤
│ [Back Button + Series Title]               │
├─────────────────────────────────────────────┤
│ [Left Sidebar]  │  [Right Content]          │
│                 │                           │
│ - 미팅 목록     │  - 선택된 미팅 노트       │
│ - 새 미팅 버튼  │  - 읽기 전용 뷰           │
│ - 액션 아이템   │                           │
│                 │                           │
│ (고정 너비)     │  (가변 너비)              │
└─────────────────┴───────────────────────────┘
```

#### Header
```
동일: 대시보드 Header와 동일
```

#### Back Button + Series Title
```
Padding: 24px
Background: #FFFFFF
Border Bottom: 1px solid #F0F0F0

레이아웃:
  [← 대시보드] Text 버튼
  └─ 8px 간격 ─┘

  ┌─────────────────────────────────────┐
  │ 이준호와의 1:1            [⚙ 설정] │  ← H2, 30px
  │ 반복: 매주 | 총 12회 미팅           │  ← Body Small, Gray 700
  └─────────────────────────────────────┘

  Card 스타일:
    - Background #FAFAFA
    - Border 1px solid #F0F0F0
    - Border Radius 8px
    - Padding 16px 20px
    - Margin Top 16px
```

#### Left Sidebar
```
Width: 320px (고정)
Background: #FFFFFF
Border Right: 1px solid #F0F0F0
Padding: 24px
Overflow-Y: Auto

[+ 새 미팅 노트] 버튼:
  - Width: 100%
  - Secondary 버튼
  - Margin Bottom: 16px

미팅 목록:
  각 아이템:
    ┌─────────────────┐
    │● 2024.01.15    │  ← Body, Gray 900, ● = 선택 표시 (Primary 500)
    │  미완료: 3      │  ← Caption, Warning 500
    └─────────────────┘

    Height: auto, Min Height 60px
    Padding: 12px
    Border Radius: 6px
    Margin Bottom: 8px

    상태:
      - Default: Background transparent, Border 1px solid transparent
      - Hover: Background #FAFAFA, Border #D9D9D9
      - Selected: Background #E6F4FF, Border #1677FF

구분선:
  - Margin: 24px 0
  - Border Top 1px solid #F0F0F0

미완료 액션 아이템 섹션:
  - 타이틀: "미완료 액션 아이템" (Body, Semibold)
  - Margin Bottom: 12px
  - 리스트:
    각 항목:
      □ 코드 리뷰 가이드   ← Checkbox + Body Small
        (01.15)            ← Caption, Gray 500

      Padding: 8px 0
      Hover: Background #FAFAFA
```

#### Right Content
```
Flex: 1 (남은 공간 차지)
Background: #FFFFFF
Padding: 24px 32px
Overflow-Y: Auto

미팅 노트 뷰어:
  - 날짜: H3, 24px, Margin Bottom 8px
  - 구분선: 1px solid #F0F0F0, Margin Bottom 24px
  - 노트 내용: 에디터 스타일 적용 (읽기 전용)

클릭 시 에디터 모드로 전환:
  - URL 변경: /series/:id → /series/:id/note/:noteId
  - 에디터 UI로 교체
```

#### 빈 상태
```
[노트 선택 안 됨]
Right Content 영역:
  - Icon: FileTextOutlined (64px, Gray 300)
  - 메시지: "왼쪽에서 미팅을 선택하세요"
  - 중앙 정렬

[노트 없음]
Left Sidebar에 메시지:
  - "첫 번째 미팅 노트를 작성해보세요"
  - [+ 새 미팅 노트] 버튼 강조
```

---

### 6.4 미팅 노트 에디터

#### 영역 구성
```
┌─────────────────────────────────────────────┐
│ [Header]                                    │
├─────────────────────────────────────────────┤
│ [Editor Toolbar]                            │
│ [← 시리즈명]  [자동 저장 상태]  [삭제]     │
├─────────────────────────────────────────────┤
│ [날짜 선택기]                               │
├─────────────────────────────────────────────┤
│                                             │
│ [Tiptap Editor Area]                        │
│                                             │
│                                             │
│                                             │
│ (전체 스크롤 영역)                          │
│                                             │
└─────────────────────────────────────────────┘
```

#### Editor Toolbar
```
Background: #FFFFFF
Border Bottom: 1px solid #F0F0F0
Padding: 12px 24px
Sticky: Top 0 (스크롤 시 고정)
Z-Index: 10

레이아웃 (3단 구성):
  [좌측]
    [← 이준호와의 1:1] Text 버튼

  [중앙]
    자동 저장 상태 표시
      - "자동 저장됨 ✓" (Success 500, Caption)
      - "저장 중..." (Gray 500, Caption + Spinner)
      - "저장 실패" (Error 500, Caption + [재시도] 버튼)

  [우측]
    [삭제] Danger Text 버튼
```

#### 날짜 선택기
```
Padding: 16px 24px
Background: #FAFAFA
Border Bottom: 1px solid #F0F0F0

레이아웃:
  "2024년 1월 15일" [날짜 변경 ▼]
  └─ H3, 24px ─┘  └─ Text 버튼 ─┘

드롭다운:
  - DatePicker 컴포넌트
  - 날짜 변경 시 즉시 저장
```

#### 포맷 툴바
```
Background: #FFFFFF
Border Bottom: 1px solid #F0F0F0
Padding: 8px 24px
Sticky: Top 52px (Editor Toolbar 아래)

버튼 그룹:
  [H1] [H2] [H3] | [B] [I] | [□] [•] [-] | [링크]

각 버튼:
  - Size: 32x32px
  - Border Radius: 4px
  - Icon Size: 16px
  - Color: Gray 700
  - Hover: Background #FAFAFA
  - Active: Background #E6F4FF, Color Primary 500
  - Disabled: Color Gray 400

버튼 그룹 구분선:
  - Width 1px, Height 20px
  - Background #F0F0F0
  - Margin 0 8px
```

#### Tiptap Editor Area
```
Padding: 32px 24px
Background: #FFFFFF
Max Width: 800px (읽기 편한 너비)
Margin: 0 auto (중앙 정렬)
Min Height: calc(100vh - 240px) (충분한 편집 공간)

에디터 스타일:
  - Font Family: -apple-system, BlinkMacSystemFont, sans-serif
  - Base Font Size: 16px
  - Line Height: 1.75 (28px)
  - Color: Gray 900
  - Focus: Outline none (커서만 표시)

포커스 상태:
  - 커서: 2px solid Primary 500, Blink 애니메이션
  - Selection: Background #B7EB8F, Opacity 0.5
```

#### "/" 명령어 팔레트
```
위치: 커서 위치 바로 아래
Width: 280px
Background: #FFFFFF
Border Radius: 8px
Box Shadow: 0 4px 12px rgba(0,0,0,0.15)
Padding: 4px 0
Z-Index: 100

메뉴 구조:
  ┌────────────────────────┐
  │ 블록 타입 선택         │  ← Caption, Gray 500, Padding 8px 12px
  ├────────────────────────┤
  │ /h1  제목 1            │  ← Body, 각 항목 Padding 8px 12px
  │ /h2  제목 2            │
  │ /h3  제목 3            │
  ├────────────────────────┤  ← 구분선 1px solid #F0F0F0
  │ /bullet  불릿 목록     │
  │ /number  번호 목록     │
  │ /todo  체크박스        │
  ├────────────────────────┤
  │ /quote  인용문         │
  │ /divider  구분선       │
  └────────────────────────┘

항목 상태:
  - Default: Background transparent
  - Hover: Background #F5F5F5
  - Selected (키보드): Background #E6F4FF, Border Left 2px solid Primary 500

키보드 네비게이션:
  - ↑↓: 항목 이동
  - Enter: 선택
  - Esc: 팔레트 닫기
  - 계속 타이핑: 필터링 (예: "/h" 입력 시 h1, h2, h3만 표시)
```

#### 하단 힌트 바
```
Position: Fixed Bottom 0
Width: 100%
Background: #FAFAFA
Border Top: 1px solid #F0F0F0
Padding: 8px 24px
Z-Index: 5

내용:
  "/" 입력으로 블록 타입 변경 | Ctrl+S 저장 | 마크다운 지원
  └─ Caption, Gray 500, 가운데 정렬 ─┘
```

#### 에디터 내 요소 스타일

##### 제목
```
H1:
  - Font Size 32px, Weight 700, Line Height 42px
  - Margin Top 24px, Margin Bottom 16px
  - Color Gray 900

H2:
  - Font Size 24px, Weight 600, Line Height 34px
  - Margin Top 20px, Margin Bottom 12px
  - Color Gray 900

H3:
  - Font Size 18px, Weight 600, Line Height 27px
  - Margin Top 16px, Margin Bottom 8px
  - Color Gray 900
```

##### 단락
```
Paragraph:
  - Font Size 16px, Weight 400, Line Height 28px
  - Margin Bottom 12px
  - Color Gray 900
```

##### 리스트
```
Bullet List:
  - Padding Left 24px
  - Margin Bottom 12px
  - Bullet: Disc, Color Primary 500

Numbered List:
  - Padding Left 24px
  - Margin Bottom 12px
  - Number: Decimal, Color Primary 500

List Item:
  - Padding Left 8px
  - Margin Bottom 4px
```

##### 체크박스 (To-Do List)
```
구조:
  [Checkbox] 할 일 내용
  └─ 8px ─┘

Checkbox:
  - Size 18x18px
  - Vertical Align Middle
  - Margin Right 8px

Unchecked:
  - Border 1.5px solid #D9D9D9
  - Background transparent
  - Border Radius 2px

Checked:
  - Background #52C41A
  - Border #52C41A
  - Checkmark #FFFFFF
  - 텍스트에 자동 Strikethrough (Color Gray 500)

Hover:
  - Border Color Primary 500
  - Cursor pointer
```

##### 인용문
```
Blockquote:
  - Border Left 4px solid #D9D9D9
  - Padding Left 16px
  - Margin 16px 0
  - Font Style Italic
  - Color Gray 700
```

##### 구분선
```
Horizontal Rule:
  - Height 1px
  - Background #F0F0F0
  - Margin 24px 0
```

##### 코드 블록 (향후 확장)
```
Code Block:
  - Background #F5F5F5
  - Border 1px solid #D9D9D9
  - Border Radius 6px
  - Padding 12px 16px
  - Font Family Monospace
  - Font Size 14px
  - Line Height 20px
  - Color #262626
```

---

## 7. 페이지 헤더 디자인 시스템

### 7.1 디자인 원칙

#### 일관성 (Consistency)
- **모든 페이지는 동일한 헤더 구조를 따라야 합니다**
- 배경색, 간격, 타이포그래피가 전체 애플리케이션에서 일관되어야 함
- 사용자가 어느 페이지에 있든 예측 가능한 경험 제공

#### 계층 구조 (Hierarchy)
- 페이지 제목이 가장 눈에 띄어야 함 (H2, 30px, Semibold)
- 부제목/메타 정보는 보조적 역할 (Body, 14px, Secondary color)
- 액션 버튼은 우측 정렬로 명확히 구분

#### 접근성 (Accessibility)
- 충분한 색상 대비 (WCAG AA 준수)
- 모바일에서 터치 타겟 크기 보장 (최소 44px)
- 스크린리더 호환 시맨틱 마크업

### 7.2 컴포넌트 구조

```
[Page Header Component]
┌─────────────────────────────────────────────────────────┐
│                                                         │
│  [Title Section]               [Action Section]        │
│  ┌───────────────┐              ┌──────────┐          │
│  │ Page Title    │              │ [Button] │          │
│  │ (Subtitle)    │              └──────────┘          │
│  └───────────────┘                                     │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

#### HTML 구조 예시
```html
<div class="page-header">
  <div class="page-header-title-section">
    <h2 class="page-header-title">Page Title</h2>
    <span class="page-header-subtitle">Optional subtitle or meta info</span>
  </div>
  <div class="page-header-actions">
    <button>Action Button</button>
  </div>
</div>
```

### 7.3 디자인 토큰

#### 배경 (Background)
```css
--page-header-bg: #fafafa (Gray-50)
```
- **모든 페이지 헤더는 회색 배경을 사용합니다**
- 주요 콘텐츠 영역과 시각적으로 구분됨
- 깔끔하고 전문적인 느낌 제공

#### 간격 (Spacing)
```css
--page-header-padding-y: 24px (lg)      /* 상하 패딩 */
--page-header-padding-x: 24px (lg)      /* 좌우 패딩 */
--page-header-margin-bottom: 24px (lg)  /* 헤더 하단 여백 */

--page-header-title-subtitle-gap: 4px (xs)  /* 제목-부제목 간격 */
--page-header-action-gap: 16px (md)         /* 액션 버튼 간 간격 */
```

#### 타이포그래피 (Typography)
```css
/* Page Title */
--page-header-title-size: 30px          /* H2 크기 */
--page-header-title-weight: 600         /* Semibold */
--page-header-title-line-height: 1.3    /* 39px */
--page-header-title-color: rgba(0,0,0,0.85)  /* Primary text */

/* Subtitle / Meta */
--page-header-subtitle-size: 14px       /* Body 크기 */
--page-header-subtitle-weight: 400      /* Regular */
--page-header-subtitle-line-height: 1.6 /* 22.4px */
--page-header-subtitle-color: rgba(0,0,0,0.65)  /* Secondary text */
```

### 7.4 페이지별 적용 사례

#### Case 1: Dashboard 페이지
```
┌──────────────────────────────────────────────┐
│ Dashboard                      [+ New 1:1]   │
└──────────────────────────────────────────────┘

구성:
- Title: "Dashboard" (H2)
- Action: Primary 버튼 (우측 정렬)
- Subtitle: 없음
```

#### Case 2: 내 담당 액션 아이템 페이지
```
┌──────────────────────────────────────────────┐
│ 내 담당 액션 아이템                          │
│ 미완료 3개 · 완료 0개                        │
└──────────────────────────────────────────────┘

구성:
- Title: "내 담당 액션 아이템" (H2)
- Subtitle: "미완료 3개 · 완료 0개" (Secondary text)
- Action: 없음 (필터는 헤더 외부에 배치)
```

#### Case 3: Member Management 페이지
```
┌──────────────────────────────────────────────┐
│ Member Management                            │
│ ACME Corp                                    │
└──────────────────────────────────────────────┘

구성:
- Title: "Member Management" (H2)
- Subtitle: Organization name (Secondary text)
- Action: 없음
```

### 7.5 상태별 스타일

#### Default State
```css
Background: #fafafa
Border Radius: 8px (rounded corners)
Box Shadow: none
```

#### Bordered Variant (필터/탭이 있는 경우)
```css
Border Bottom: 1px solid #f0f0f0
Border Radius: 0 (no rounded corners)
```

#### Compact Variant (간격 축소)
```css
Padding Y: 16px (md) instead of 24px
```

### 7.6 반응형 동작

#### Desktop (1024px+)
```
┌─────────────────────────────────────┐
│ Title         Subtitle    [Button]  │  ← 가로 정렬
└─────────────────────────────────────┘
```

#### Mobile (< 768px)
```
┌─────────────────────────┐
│ Title                   │
│ Subtitle                │  ← 세로 스택
│ [Button (Full Width)]   │
└─────────────────────────┘

변경사항:
- Flex-direction: column
- 액션 버튼 전체 너비 (flex: 1)
- Padding: 16px (md)
```

### 7.7 사용 가이드라인

#### 필수 (MUST)
- ✅ 모든 페이지는 `.page-header` 클래스 사용
- ✅ 회색 배경 (`--page-header-bg`) 적용
- ✅ 제목은 H2 태그 + `.page-header-title` 클래스 사용
- ✅ Subtitle이 있다면 `.page-header-subtitle` 클래스 사용

#### 권장 (SHOULD)
- ✅ 제목은 간결하게 (1~3 단어)
- ✅ Subtitle은 부가 정보만 (메타 데이터, 카운트 등)
- ✅ 액션 버튼은 최대 2개까지
- ✅ CSS Variable 사용 (하드코딩 금지)

#### 금지 (MUST NOT)
- ❌ 인라인 스타일로 헤더 커스터마이징 금지
- ❌ 헤더 배경색 임의 변경 금지
- ❌ 타이포그래피 토큰 무시 금지
- ❌ 페이지마다 다른 구조 사용 금지

### 7.8 CSS 클래스 레퍼런스

```css
/* 기본 구조 */
.page-header                  /* 메인 컨테이너 */
.page-header-title-section    /* 제목 영역 (제목+부제목) */
.page-header-title            /* 페이지 제목 (H2) */
.page-header-subtitle         /* 부제목/메타 정보 */
.page-header-actions          /* 액션 버튼 영역 */

/* 변형 (Variants) */
.page-header-bordered         /* 하단 보더 추가 */
.page-header-compact          /* 간격 축소 */
.page-header-simple           /* 배경 제거 (특수 케이스) */
```

### 7.9 접근성 체크리스트

- [ ] 제목이 시맨틱 H2 태그로 마크업됨
- [ ] 색상 대비 WCAG AA 준수 (4.5:1 이상)
- [ ] 모바일에서 버튼 터치 타겟 44px 이상
- [ ] 스크린리더가 제목을 정확히 읽음
- [ ] 키보드로 액션 버튼 접근 가능

### 7.10 마이그레이션 가이드

기존 페이지를 새로운 Page Header 시스템으로 마이그레이션하는 방법:

#### Before (기존 코드)
```tsx
// Dashboard.tsx
<div className="dashboard-header">
  <Title level={2}>Dashboard</Title>
  <Button type="primary">New 1:1</Button>
</div>
```

```css
/* Dashboard.css */
.dashboard-header {
  display: flex;
  justify-content: space-between;
  margin-bottom: 24px;
}
```

#### After (마이그레이션 후)
```tsx
// Dashboard.tsx
<div className="page-header">
  <div className="page-header-title-section">
    <h2 className="page-header-title">Dashboard</h2>
  </div>
  <div className="page-header-actions">
    <Button type="primary">New 1:1</Button>
  </div>
</div>
```

```css
/* Dashboard.css */
/* .dashboard-header 스타일 삭제 - 이제 utilities.css의 .page-header 사용 */
```

---

## 8. 에디터 UI 디자인

### 8.1 Tiptap 에디터 커스터마이징

#### 기본 설정
```
포커스 동작:
  - 클릭 시 즉시 포커스
  - 커서 깜빡임: 1s interval
  - Outline 제거 (브라우저 기본 스타일 무시)

선택 영역:
  - Background #B7EB8F (Green-3)
  - Opacity 0.5
  - Border Radius 2px

플레이스홀더:
  - "여기에 내용을 입력하세요..." 또는 "/" 입력으로 명령어 사용"
  - Color Gray 400
  - Font Size 16px
  - Italic
```

#### 실시간 마크다운 변환
```
사용자가 마크다운 문법 입력 시 즉시 스타일 적용:

  # + Space → H1
  ## + Space → H2
  ### + Space → H3
  - + Space → Bullet List
  1. + Space → Numbered List
  - [ ] + Space → Checkbox (Unchecked)
  - [x] + Space → Checkbox (Checked)
  > + Space → Blockquote
  --- + Enter → Horizontal Rule
  ``` + Enter → Code Block (향후)

변환 애니메이션:
  - 텍스트 → 스타일 변환 시 150ms Fade 전환
```

#### 자동 저장 메커니즘
```
트리거:
  - 입력 멈춤 후 1초 (debounce)
  - Ctrl+S 키보드 단축키
  - 에디터 포커스 해제 시

상태 표시:
  - 저장 중: Spinner + "저장 중..."
  - 성공: Checkmark + "자동 저장됨 ✓" (3초 후 페이드)
  - 실패: Error Icon + "저장 실패" + [재시도] 버튼

로컬 스토리지 백업:
  - 저장 실패 시 LocalStorage에 임시 저장
  - 다음 접속 시 복구 옵션 제공
```

### 8.2 "/" 명령어 팔레트 상세

#### 트리거 조건
```
"/" 입력 시점:
  1. 빈 줄의 시작 위치
  2. 단락 시작 위치
  3. 리스트 아이템 시작 위치

트리거 안 되는 경우:
  - 단어 중간 (예: "https://...")
  - 코드 블록 내부
  - 이미 스타일이 적용된 블록
```

#### 필터링
```
사용자 입력에 따른 실시간 필터링:
  "/" → 전체 목록 표시
  "/h" → h1, h2, h3만 표시
  "/he" → heading 관련 항목만
  "/todo" → todo 항목만

매칭 알고리즘:
  - 대소문자 무시
  - 앞글자 일치 우선
  - 없으면 포함 검색
```

#### 아이콘 표시
```
각 명령어에 아이콘 추가:
  /h1 → [H1 아이콘] 제목 1
  /h2 → [H2 아이콘] 제목 2
  /bullet → [• 아이콘] 불릿 목록
  /todo → [☐ 아이콘] 체크박스

아이콘 크기: 16x16px
아이콘 색상: Gray 500
아이콘 간격: 우측 8px
```

#### 키보드 단축키 표시 (향후)
```
오른쪽 끝에 단축키 힌트:
  /h1  제목 1                  Ctrl+Alt+1
  └──────┘                     └────────┘
  명령어                       단축키

단축키 스타일:
  - Font 11px, Monospace
  - Color Gray 400
  - Background Gray 100
  - Padding 2px 4px
  - Border Radius 2px
```

### 8.3 체크박스 상호작용

#### 클릭 동작
```
체크박스 클릭 시:
  1. 체크 상태 토글
  2. 텍스트 스타일 변경 (취소선 적용/제거)
  3. 즉시 자동 저장 트리거
  4. 액션 아이템 카운트 업데이트

애니메이션:
  - 체크 표시: Scale 0.8 → 1, 150ms ease-out
  - 취소선: Width 0 → 100%, 200ms ease-out
```

#### 텍스트 스타일 변화
```
Unchecked:
  - 텍스트: Color Gray 900, Font Weight 400
  - 데코레이션: None

Checked:
  - 텍스트: Color Gray 500, Font Weight 400
  - 데코레이션: Line-through, Thickness 1px
```

#### 드래그 정렬 (향후)
```
체크박스 리스트 항목 드래그 가능:
  - 좌측 Drag Handle 표시 (::아이콘)
  - Hover 시 Handle 표시
  - Drag 중 투명도 0.6
  - Drop 위치 표시선 (Primary 500, 2px)
```

---

## 9. Ant Design 테마 설정

### 9.1 토큰 설정 코드

```typescript
// frontend/src/theme/antd-theme.ts

import type { ThemeConfig } from 'antd';

export const antdTheme: ThemeConfig = {
  token: {
    // Color Tokens
    colorPrimary: '#1677FF',        // Primary-500
    colorSuccess: '#52C41A',        // Success-500
    colorWarning: '#FAAD14',        // Warning-500
    colorError: '#FF4D4F',          // Error-500
    colorInfo: '#1677FF',           // Info-500 (Primary와 동일)

    colorBgBase: '#FFFFFF',         // 기본 배경
    colorBgContainer: '#FFFFFF',    // 컨테이너 배경
    colorBgElevated: '#FFFFFF',     // 상승된 배경 (Modal, Dropdown)
    colorBgLayout: '#FAFAFA',       // 레이아웃 배경

    colorTextBase: 'rgba(0, 0, 0, 0.85)',        // 주요 텍스트
    colorTextSecondary: 'rgba(0, 0, 0, 0.65)',   // 보조 텍스트
    colorTextTertiary: 'rgba(0, 0, 0, 0.45)',    // 3차 텍스트
    colorTextQuaternary: 'rgba(0, 0, 0, 0.25)',  // 4차 텍스트

    colorBorder: '#D9D9D9',         // 기본 테두리
    colorBorderSecondary: '#F0F0F0', // 보조 테두리

    // Typography Tokens
    fontSize: 14,                    // 기본 폰트 크기
    fontSizeHeading1: 38,
    fontSizeHeading2: 30,
    fontSizeHeading3: 24,
    fontSizeHeading4: 20,
    fontSizeLG: 16,                  // Body Large
    fontSizeSM: 13,                  // Body Small
    fontSizeXS: 12,                  // Caption

    fontFamily: "-apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif",
    fontFamilyCode: "'SF Mono', 'Consolas', 'Monaco', 'Courier New', monospace",

    fontWeightStrong: 600,

    lineHeight: 1.6,
    lineHeightHeading1: 1.2,
    lineHeightHeading2: 1.3,
    lineHeightHeading3: 1.4,
    lineHeightHeading4: 1.4,

    // Spacing Tokens
    margin: 16,                      // md
    marginXS: 4,
    marginSM: 8,
    marginLG: 24,
    marginXL: 32,
    marginXXL: 48,

    padding: 16,
    paddingXS: 4,
    paddingSM: 8,
    paddingLG: 24,
    paddingXL: 32,

    // Border Tokens
    borderRadius: 6,                 // 기본 라운드
    borderRadiusLG: 8,              // 카드, 모달
    borderRadiusSM: 4,              // 작은 요소
    borderRadiusXS: 2,              // 아주 작은 요소

    // Component Specific
    controlHeight: 32,               // 기본 입력/버튼 높이
    controlHeightLG: 40,             // Large 크기
    controlHeightSM: 24,             // Small 크기

    // Shadow Tokens
    boxShadow: '0 1px 2px rgba(0, 0, 0, 0.04)',
    boxShadowSecondary: '0 4px 12px rgba(0, 0, 0, 0.08)',
    boxShadowTertiary: '0 6px 16px rgba(0, 0, 0, 0.12)',

    // Motion Tokens
    motionDurationSlow: '0.2s',      // 느린 애니메이션
    motionDurationMid: '0.15s',      // 중간 애니메이션
    motionDurationFast: '0.1s',      // 빠른 애니메이션

    // Z-Index
    zIndexBase: 0,
    zIndexPopupBase: 1000,           // Dropdown, Tooltip
  },

  components: {
    // Button 컴포넌트
    Button: {
      primaryColor: '#FFFFFF',
      primaryShadow: '0 2px 4px rgba(0, 0, 0, 0.1)',
      defaultBorderColor: '#D9D9D9',
      defaultColor: 'rgba(0, 0, 0, 0.85)',
      defaultHoverBorderColor: '#1677FF',
      defaultHoverColor: '#1677FF',
      dangerColor: '#FF4D4F',
      controlHeight: 32,
      controlHeightLG: 40,
      controlHeightSM: 24,
      paddingInline: 16,
      paddingInlineLG: 32,
      paddingInlineSM: 12,
      borderRadius: 6,
      fontWeight: 400,
    },

    // Input 컴포넌트
    Input: {
      controlHeight: 32,
      controlHeightLG: 40,
      paddingBlock: 7,
      paddingBlockLG: 11,
      paddingInline: 11,
      borderRadius: 6,
      activeBorderColor: '#1677FF',
      activeShadow: '0 0 0 2px rgba(22, 119, 255, 0.1)',
      errorActiveShadow: '0 0 0 2px rgba(255, 77, 79, 0.1)',
    },

    // Card 컴포넌트
    Card: {
      borderRadius: 8,
      boxShadow: '0 1px 2px rgba(0, 0, 0, 0.04)',
      headerHeight: 56,
      headerFontSize: 16,
      headerFontWeight: 600,
      paddingLG: 16,
    },

    // Modal 컴포넌트
    Modal: {
      contentBg: '#FFFFFF',
      headerBg: '#FFFFFF',
      borderRadius: 8,
      boxShadow: '0 6px 16px rgba(0, 0, 0, 0.12)',
      titleFontSize: 20,
      titleLineHeight: 1.4,
    },

    // Checkbox 컴포넌트
    Checkbox: {
      size: 16,
      borderRadius: 2,
      colorBorder: '#D9D9D9',
      colorPrimary: '#1677FF',
      colorPrimaryHover: '#0958D9',
    },

    // Dropdown 컴포넌트
    Dropdown: {
      borderRadius: 8,
      boxShadowSecondary: '0 4px 12px rgba(0, 0, 0, 0.15)',
      paddingBlock: 4,
      controlItemBgHover: '#F5F5F5',
      controlItemBgActive: '#E6F4FF',
    },

    // Message / Notification 컴포넌트
    Message: {
      contentBg: '#FFFFFF',
      borderRadius: 8,
    },

    Notification: {
      width: 384,
      borderRadius: 8,
    },
  },

  algorithm: undefined, // 기본 알고리즘 사용 (향후 dark mode는 algorithm: theme.darkAlgorithm)
};
```

### 9.2 테마 적용 예시

```typescript
// frontend/src/App.tsx

import React from 'react';
import { ConfigProvider } from 'antd';
import { antdTheme } from './theme/antd-theme';

function App() {
  return (
    <ConfigProvider theme={antdTheme}>
      {/* 앱 라우터 및 컴포넌트 */}
    </ConfigProvider>
  );
}

export default App;
```

### 9.3 에디터 전용 CSS

```css
/* frontend/src/styles/editor.css */

.tiptap-editor {
  /* 기본 스타일 */
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
  font-size: 16px;
  line-height: 1.75;
  color: rgba(0, 0, 0, 0.85);
  padding: 32px 24px;
  max-width: 800px;
  margin: 0 auto;
  min-height: calc(100vh - 240px);
  outline: none;
}

.tiptap-editor:focus {
  outline: none;
}

/* 플레이스홀더 */
.tiptap-editor .is-empty::before {
  content: attr(data-placeholder);
  color: rgba(0, 0, 0, 0.25);
  font-style: italic;
  pointer-events: none;
  position: absolute;
}

/* 제목 스타일 */
.tiptap-editor h1 {
  font-size: 32px;
  font-weight: 700;
  line-height: 1.3;
  margin-top: 24px;
  margin-bottom: 16px;
  color: rgba(0, 0, 0, 0.85);
}

.tiptap-editor h2 {
  font-size: 24px;
  font-weight: 600;
  line-height: 1.4;
  margin-top: 20px;
  margin-bottom: 12px;
  color: rgba(0, 0, 0, 0.85);
}

.tiptap-editor h3 {
  font-size: 18px;
  font-weight: 600;
  line-height: 1.5;
  margin-top: 16px;
  margin-bottom: 8px;
  color: rgba(0, 0, 0, 0.85);
}

/* 단락 */
.tiptap-editor p {
  margin-bottom: 12px;
}

/* 리스트 */
.tiptap-editor ul,
.tiptap-editor ol {
  padding-left: 24px;
  margin-bottom: 12px;
}

.tiptap-editor ul li {
  list-style-type: disc;
  padding-left: 8px;
  margin-bottom: 4px;
}

.tiptap-editor ol li {
  list-style-type: decimal;
  padding-left: 8px;
  margin-bottom: 4px;
}

.tiptap-editor ul::marker {
  color: #1677FF;
}

.tiptap-editor ol::marker {
  color: #1677FF;
}

/* 체크박스 (To-Do List) */
.tiptap-editor ul[data-type="taskList"] {
  list-style: none;
  padding-left: 0;
}

.tiptap-editor ul[data-type="taskList"] li {
  display: flex;
  align-items: flex-start;
  gap: 8px;
}

.tiptap-editor ul[data-type="taskList"] li input[type="checkbox"] {
  width: 18px;
  height: 18px;
  margin-top: 5px;
  flex-shrink: 0;
  cursor: pointer;
  border: 1.5px solid #D9D9D9;
  border-radius: 2px;
  appearance: none;
  background-color: transparent;
  position: relative;
}

.tiptap-editor ul[data-type="taskList"] li input[type="checkbox"]:hover {
  border-color: #1677FF;
}

.tiptap-editor ul[data-type="taskList"] li input[type="checkbox"]:checked {
  background-color: #52C41A;
  border-color: #52C41A;
}

.tiptap-editor ul[data-type="taskList"] li input[type="checkbox"]:checked::after {
  content: '';
  position: absolute;
  left: 5px;
  top: 2px;
  width: 5px;
  height: 9px;
  border: solid white;
  border-width: 0 2px 2px 0;
  transform: rotate(45deg);
}

.tiptap-editor ul[data-type="taskList"] li[data-checked="true"] > div {
  text-decoration: line-through;
  color: rgba(0, 0, 0, 0.45);
}

/* 인용문 */
.tiptap-editor blockquote {
  border-left: 4px solid #D9D9D9;
  padding-left: 16px;
  margin: 16px 0;
  font-style: italic;
  color: rgba(0, 0, 0, 0.65);
}

/* 구분선 */
.tiptap-editor hr {
  height: 1px;
  background-color: #F0F0F0;
  border: none;
  margin: 24px 0;
}

/* 선택 영역 */
.tiptap-editor ::selection {
  background-color: rgba(183, 235, 143, 0.5); /* Green-3, 50% opacity */
}

/* 코드 블록 (향후) */
.tiptap-editor pre {
  background-color: #F5F5F5;
  border: 1px solid #D9D9D9;
  border-radius: 6px;
  padding: 12px 16px;
  overflow-x: auto;
  font-family: 'SF Mono', 'Consolas', 'Monaco', monospace;
  font-size: 14px;
  line-height: 1.5;
  color: #262626;
  margin: 16px 0;
}

.tiptap-editor code {
  font-family: 'SF Mono', 'Consolas', 'Monaco', monospace;
  background-color: #F5F5F5;
  padding: 2px 6px;
  border-radius: 3px;
  font-size: 14px;
}

/* 명령어 팔레트 */
.command-palette {
  width: 280px;
  background: #FFFFFF;
  border-radius: 8px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  padding: 4px 0;
  z-index: 100;
  overflow: hidden;
}

.command-palette-header {
  padding: 8px 12px;
  font-size: 12px;
  color: rgba(0, 0, 0, 0.45);
  font-weight: 600;
}

.command-palette-item {
  padding: 8px 12px;
  font-size: 14px;
  color: rgba(0, 0, 0, 0.85);
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 8px;
  transition: background-color 0.15s;
}

.command-palette-item:hover {
  background-color: #F5F5F5;
}

.command-palette-item.is-selected {
  background-color: #E6F4FF;
  border-left: 2px solid #1677FF;
  padding-left: 10px;
}

.command-palette-divider {
  height: 1px;
  background-color: #F0F0F0;
  margin: 4px 0;
}

/* 포맷 툴바 */
.format-toolbar {
  background: #FFFFFF;
  border-bottom: 1px solid #F0F0F0;
  padding: 8px 24px;
  display: flex;
  gap: 4px;
  align-items: center;
  position: sticky;
  top: 52px;
  z-index: 10;
}

.format-toolbar-button {
  width: 32px;
  height: 32px;
  border-radius: 4px;
  border: none;
  background: transparent;
  color: rgba(0, 0, 0, 0.65);
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.15s;
}

.format-toolbar-button:hover {
  background-color: #FAFAFA;
}

.format-toolbar-button.is-active {
  background-color: #E6F4FF;
  color: #1677FF;
}

.format-toolbar-button:disabled {
  color: rgba(0, 0, 0, 0.25);
  cursor: not-allowed;
}

.format-toolbar-divider {
  width: 1px;
  height: 20px;
  background-color: #F0F0F0;
  margin: 0 8px;
}
```

---
## 10. 테이블 및 필터 UI 디자인 시스템

### 9.1 테이블 디자인 (Table Design)

#### 기본 원칙
- **명확한 데이터 계층**: 헤더와 데이터 행이 시각적으로 명확히 구분됨
- **읽기 편한 밀도**: 충분한 셀 패딩으로 정보 가독성 확보
- **일관된 정렬**: 텍스트는 좌측, 숫자는 우측, 액션은 우측 정렬
- **호버 피드백**: 행에 마우스 올릴 때 배경색 변경으로 현재 위치 표시

#### 테이블 구조
```
┌─────────────────────────────────────────────┐
│ [Header Row]                                │  ← Table Header
│ Column 1  │  Column 2  │  Column 3  │ Actions│
├─────────────────────────────────────────────┤
│ [Data Row 1]                                │  ← Table Row (hover: #FAFAFA)
│ Data      │  Data      │  Data      │ [Btn]  │
├─────────────────────────────────────────────┤
│ [Data Row 2]                                │
│ Data      │  Data      │  Data      │ [Btn]  │
└─────────────────────────────────────────────┘
```

#### 테이블 헤더 (Table Header)
```
스타일:
- Background: #FFFFFF (--color-bg-base)
- Text Color: rgba(0,0,0,0.85) (--color-text-base)
- Font Weight: 600 (Semibold)
- Font Size: 14px
- Border Bottom: 1px solid #F0F0F0 (--color-border-secondary)
- Padding: 12px 16px

사용 토큰:
- --table-header-bg
- --table-header-text-color
- --table-header-font-weight
- --table-header-border-bottom
- --table-cell-padding-vertical
- --table-cell-padding-horizontal
```

#### 테이블 행 (Table Row)
```
기본 상태:
- Background: #FFFFFF (--table-row-bg)
- Border Bottom: 1px solid #F0F0F0 (--table-row-border-bottom)
- Min Height: 60px (--table-row-min-height)
- Padding: 12px 16px

호버 상태:
- Background: #FAFAFA (--table-row-hover-bg)
- Cursor: pointer (인터랙티브한 경우만)

사용 토큰:
- --table-row-bg
- --table-row-hover-bg
- --table-row-border-bottom
- --table-row-min-height
```

#### 테이블 빈 상태 (Empty State)
```
레이아웃:
- Padding: 80px 24px (--table-empty-padding)
- 중앙 정렬 (flex center)

구성:
  [Icon: 64px, Color #D9D9D9]
  "데이터가 없습니다"           ← H3, Gray 900
  "검색 조건을 변경해보세요"    ← Body, Gray 700

사용 토큰:
- --table-empty-padding
- --table-empty-icon-size
- --table-empty-icon-color
```

#### Ant Design Table 커스터마이징 예시
```typescript
import { Table } from 'antd';
import type { ColumnsType } from 'antd/es/table';

const columns: ColumnsType<DataType> = [
  {
    title: 'Name',
    dataIndex: 'name',
    key: 'name',
  },
  {
    title: 'Actions',
    key: 'actions',
    width: 120,
    align: 'right',
    render: () => <Button size="small">Edit</Button>,
  },
];

<Table
  columns={columns}
  dataSource={data}
  rowKey="id"
  pagination={{
    pageSize: 20,
    showSizeChanger: true,
    showTotal: (total) => `Total ${total} items`,
  }}
/>
```

#### CSS 커스터마이징
```css
/* Override Ant Design table styles with design tokens */
.ant-table-thead > tr > th {
  background: var(--table-header-bg);
  color: var(--table-header-text-color);
  font-weight: var(--table-header-font-weight);
  border-bottom: var(--table-header-border-bottom);
  padding: var(--table-cell-padding-vertical) var(--table-cell-padding-horizontal);
}

.ant-table-tbody > tr {
  background: var(--table-row-bg);
  border-bottom: var(--table-row-border-bottom);
}

.ant-table-tbody > tr:hover > td {
  background: var(--table-row-hover-bg);
}
```

---

### 9.2 필터 바 디자인 (Filter Bar Design)

#### 기본 원칙
- **좌우 정렬**: 좌측에 필터(Category, Series 등), 우측에 정렬(Sort) 배치
- **명확한 레이블**: 각 컨트롤 앞에 "시리즈:", "정렬:" 등 레이블 표시
- **적절한 너비**: Select는 내용에 따라 140px~200px 범위 사용
- **즉시 반영**: 필터/정렬 변경 시 데이터 즉시 업데이트

#### 필터 바 레이아웃
```
┌───────────────────────────────────────────────────────────┐
│ [좌측 필터 그룹]                    [우측 정렬 그룹]        │
│ 시리즈: [드롭다운 ▼]               정렬: [드롭다운 ▼]      │
└───────────────────────────────────────────────────────────┘
    ↑                                      ↑
    Filter (200px)                         Sort (140px)
```

#### 필터 레이블 (Filter Label)
```
스타일:
- Font Size: 14px (--filter-label-font-size)
- Color: rgba(0,0,0,0.65) (--filter-label-color)
- Font Weight: 400
- Margin Right: 8px (--filter-label-margin-right)

사용 예:
<Space size="small" align="center">
  <span style={{
    fontSize: 'var(--filter-label-font-size)',
    color: 'var(--filter-label-color)'
  }}>
    시리즈:
  </span>
  <Select ... />
</Space>
```

#### 필터 드롭다운 (Filter Select)
```
스타일:
- Min Width: 140px (--filter-select-min-width) - 정렬용
- Default Width: 200px (--filter-select-default-width) - 필터용
- Max Width: 320px (--filter-select-max-width)
- Height: 32px (Ant Design default)
- Border: 1px solid #D9D9D9
- Border Radius: 6px

상태:
- Default: Border #D9D9D9, Background #FFFFFF
- Focus: Border #1677FF, Box Shadow 0 0 0 2px rgba(22,119,255,0.1)
- Hover: Border #1677FF

사용 토큰:
- --filter-select-min-width
- --filter-select-default-width
- --filter-select-max-width
```

#### 검색 입력 (Search Input)
```
스타일:
- Max Width: 400px (--search-input-max-width)
- Height: 32px (Medium size)
- Margin Bottom: 16px (--search-input-margin-bottom)

아이콘:
- Icon: SearchOutlined
- Color: rgba(0,0,0,0.45) (--search-icon-color)
- Position: Prefix (좌측)

기능:
- allowClear: true (X 버튼으로 입력 초기화)
- Debounce: 300ms (불필요한 API 호출 방지)

사용 토큰:
- --search-input-max-width
- --search-input-margin-bottom
- --search-icon-color
```

#### 필터 바 구현 예시
```typescript
// DashboardFilters.tsx
import { Select, Space } from 'antd';

<Space size="middle" style={{
  width: '100%',
  justifyContent: 'space-between',
  marginBottom: 'var(--filter-bar-margin-bottom)' // 24px
}}>
  {/* 좌측: 필터 */}
  <Space size="small" align="center">
    <span style={{
      fontSize: 'var(--filter-label-font-size)',
      color: 'var(--filter-label-color)'
    }}>
      시리즈:
    </span>
    <Select
      value={seriesId}
      onChange={onSeriesChange}
      style={{ width: 'var(--filter-select-default-width)' }} // 200px
      allowClear
      placeholder="전체"
    >
      {options.map(opt => (
        <Select.Option key={opt.value} value={opt.value}>
          {opt.label} ({opt.count})
        </Select.Option>
      ))}
    </Select>
  </Space>

  {/* 우측: 정렬 */}
  <Space size="small" align="center">
    <span style={{
      fontSize: 'var(--filter-label-font-size)',
      color: 'var(--filter-label-color)'
    }}>
      정렬:
    </span>
    <Select
      value={sortOrder}
      onChange={onSortChange}
      style={{ width: 'var(--filter-select-min-width)' }} // 140px
    >
      <Select.Option value="due_date_asc">마감일순</Select.Option>
      <Select.Option value="created_desc">최신순</Select.Option>
    </Select>
  </Space>
</Space>
```

#### 검색 바 구현 예시
```typescript
// MemberManagement.tsx
import { Input } from 'antd';
import { SearchOutlined } from '@ant-design/icons';

<div style={{ marginBottom: 'var(--search-input-margin-bottom)' }}>
  <Input
    placeholder="Search by name or email"
    prefix={<SearchOutlined style={{
      color: 'var(--search-icon-color)'
    }} />}
    value={searchText}
    onChange={(e) => handleSearch(e.target.value)}
    allowClear
    style={{ maxWidth: 'var(--search-input-max-width)' }} // 400px
  />
</div>
```

---

### 9.3 카드형 리스트 아이템 (Card-based List Items)

#### 기본 원칙
- **카드 형태**: 테이블 대신 카드 형태로 액션 아이템 표시
- **명확한 구분**: 각 아이템 간 8px 간격으로 구분
- **호버 피드백**: 마우스 올리면 배경 변경 + 그림자 표시
- **선택 상태**: 선택된 아이템은 파란색 배경 + 테두리

#### 리스트 아이템 구조
```
┌────────────────────────────────────────────────┐
│ [Checkbox] 제목 텍스트                  [Meta]  │  ← List Item Card
│            담당자 이름                          │
│            마감일: 2024-01-15  •  시리즈명      │
└────────────────────────────────────────────────┘
  ↑           ↑                            ↑
  Checkbox    Content                      Meta Info

Padding: 12px 16px
Border Radius: 6px
Gap between items: 8px
```

#### 리스트 아이템 스타일
```
기본 상태:
- Background: #FFFFFF (--list-item-bg)
- Border: 1px solid #F0F0F0 (--list-item-border)
- Border Radius: 6px (--list-item-border-radius)
- Padding: 12px 16px (--list-item-padding)
- Vertical Gap: 8px (--list-item-gap)

호버 상태:
- Background: #FAFAFA (--list-item-hover-bg)
- Border: 1px solid #D9D9D9 (--list-item-hover-border)
- Box Shadow: 0 1px 2px rgba(0,0,0,0.04) (--list-item-hover-shadow)
- Cursor: pointer

선택 상태:
- Background: #E6F4FF (--list-item-selected-bg)
- Border: 1px solid #1677FF (--list-item-selected-border)

사용 토큰:
- --list-item-padding
- --list-item-border-radius
- --list-item-border
- --list-item-bg
- --list-item-gap
- --list-item-hover-bg
- --list-item-hover-border
- --list-item-hover-shadow
- --list-item-selected-bg
- --list-item-selected-border
```

#### 리스트 아이템 구현 예시
```typescript
// ActionItemCard.tsx
import { Checkbox, Space, Typography } from 'antd';
import './ActionItemCard.css';

const { Text } = Typography;

<div className="action-item-card">
  <Space size="middle" style={{ width: '100%' }}>
    <Checkbox
      checked={item.is_completed}
      onChange={handleToggle}
    />
    <div style={{ flex: 1 }}>
      <Text strong>{item.content}</Text>
      <div>
        <Text type="secondary" style={{ fontSize: 13 }}>
          담당: {item.assignee_name}
        </Text>
        <Text type="secondary" style={{ fontSize: 13, marginLeft: 8 }}>
          마감: {item.due_date}
        </Text>
      </div>
    </div>
  </Space>
</div>
```

#### 리스트 아이템 CSS
```css
/* ActionItemCard.css */
.action-item-card {
  background: var(--list-item-bg);
  border: var(--list-item-border);
  border-radius: var(--list-item-border-radius);
  padding: var(--list-item-padding);
  margin-bottom: var(--list-item-gap);
  transition: all 0.2s;
}

.action-item-card:hover {
  background: var(--list-item-hover-bg);
  border: var(--list-item-hover-border);
  box-shadow: var(--list-item-hover-shadow);
  cursor: pointer;
}

.action-item-card.selected {
  background: var(--list-item-selected-bg);
  border: var(--list-item-selected-border);
}
```

---

### 9.4 페이지네이션 (Pagination)

#### 기본 원칙
- **하단 배치**: 테이블 하단 중앙 정렬
- **총 개수 표시**: "Total 50 items" 형태로 표시
- **페이지 크기 변경**: 사용자가 페이지당 항목 수 조절 가능
- **명확한 현재 페이지**: 활성 페이지는 파란색 배경

#### 페이지네이션 구조
```
┌──────────────────────────────────────────────┐
│          [< Prev] [1] [2] [3] [Next >]       │  ← Pagination
│          Total 50 items  •  10 / page        │
└──────────────────────────────────────────────┘
```

#### 페이지네이션 스타일
```
스타일:
- Margin Top: 24px (--pagination-margin-top)
- Item Size: 32px (--pagination-item-size)
- Item Border Radius: 4px
- Alignment: Center

페이지 아이템:
- Default:
  Background: #FFFFFF (--pagination-item-bg)
  Border: 1px solid #D9D9D9 (--pagination-item-border)
  Color: rgba(0,0,0,0.85)

- Hover:
  Background: #FAFAFA (--pagination-item-hover-bg)
  Border: 1px solid #1677FF

- Active (현재 페이지):
  Background: #1677FF (--pagination-item-active-bg)
  Border: 1px solid #1677FF
  Color: #FFFFFF (--pagination-item-active-color)

사용 토큰:
- --pagination-margin-top
- --pagination-item-size
- --pagination-item-bg
- --pagination-item-border
- --pagination-item-hover-bg
- --pagination-item-active-bg
- --pagination-item-active-color
```

#### 페이지네이션 구현 예시
```typescript
// MemberManagement.tsx
import { Table } from 'antd';

<Table
  columns={columns}
  dataSource={data}
  rowKey="id"
  pagination={{
    current: currentPage,
    pageSize: pageSize,
    total: totalItems,
    onChange: handlePageChange,
    showSizeChanger: true,
    showTotal: (total) => `Total ${total} items`,
    pageSizeOptions: ['10', '20', '50', '100'],
    style: {
      marginTop: 'var(--pagination-margin-top)', // 24px
      textAlign: 'center'
    },
  }}
/>
```

---

### 9.5 섹션 구분선 (Section Dividers)

#### 기본 원칙
- **그룹핑 도구**: 리스트 항목을 의미 있는 그룹으로 구분
- **텍스트 레이블**: 구분선에 "마감 임박", "진행 중" 등 카테고리 표시
- **시각적 계층**: 구분선으로 정보 구조 명확화

#### 구분선 구조
```
────── 마감 임박 ──────────────────────────
  ↑          ↑
  Line       Text Label

Margin Top: 24px
Margin Bottom: 16px
Line Color: #F0F0F0
Text: 13px, Semibold, Gray 700
```

#### 구분선 스타일
```
스타일:
- Margin Top: 24px (--divider-margin-top)
- Margin Bottom: 16px (--divider-margin-bottom)
- Line Color: #F0F0F0 (--divider-line-color)
- Line Height: 1px

텍스트 레이블:
- Font Size: 13px (--divider-text-font-size)
- Font Weight: 600 (--divider-text-font-weight)
- Color: rgba(0,0,0,0.65) (--divider-text-color)

사용 토큰:
- --divider-margin-top
- --divider-margin-bottom
- --divider-text-font-size
- --divider-text-font-weight
- --divider-text-color
- --divider-line-color
```

#### 구분선 구현 예시
```typescript
// ActionItemDashboard.tsx
import { Divider, Typography } from 'antd';

const { Text } = Typography;

const renderGroup = (title: string, items: Item[]) => {
  if (items.length === 0) return null;

  return (
    <div key={title}>
      <Divider
        orientation="left"
        style={{
          marginTop: 'var(--divider-margin-top)', // 24px
          marginBottom: 'var(--divider-margin-bottom)', // 16px
        }}
      >
        <Text
          type="secondary"
          style={{
            fontSize: 'var(--divider-text-font-size)', // 13px
            fontWeight: 'var(--divider-text-font-weight)', // 600
          }}
        >
          {title}
        </Text>
      </Divider>
      <Space direction="vertical" size="small" style={{ width: '100%' }}>
        {items.map(item => <ItemCard key={item.id} item={item} />)}
      </Space>
    </div>
  );
};

// Usage
<>
  {renderGroup('마감 임박', dueSoonItems)}
  {renderGroup('진행 중', inProgressItems)}
  {renderGroup('마감일 없음', noDueDateItems)}
</>
```

---

### 9.6 디자인 토큰 사용 가이드

#### 토큰 네이밍 규칙
```
--{category}-{element}-{property}-{variant}

예시:
- --table-header-bg (테이블 헤더 배경)
- --filter-select-min-width (필터 드롭다운 최소 너비)
- --list-item-hover-bg (리스트 아이템 호버 배경)
- --pagination-item-active-color (페이지네이션 활성 텍스트 색상)
```

#### 토큰 우선순위
1. **디자인 토큰 최우선**: `var(--table-header-bg)` 사용
2. **하드코딩 금지**: `background: #FFFFFF` 대신 토큰 사용
3. **Inline 스타일 제한**: CSS 파일에서 토큰 사용 권장
4. **Ant Design 커스터마이징**: 토큰으로 테마 오버라이드

#### 올바른 사용 예시
```css
/* ✅ GOOD: 디자인 토큰 사용 */
.custom-table-header {
  background: var(--table-header-bg);
  color: var(--table-header-text-color);
  font-weight: var(--table-header-font-weight);
}

.filter-select {
  width: var(--filter-select-default-width);
  margin-bottom: var(--filter-bar-margin-bottom);
}

/* ❌ BAD: 하드코딩 */
.custom-table-header {
  background: #FFFFFF;
  color: rgba(0, 0, 0, 0.85);
  font-weight: 600;
}

.filter-select {
  width: 200px;
  margin-bottom: 24px;
}
```

#### 반응형 토큰 사용
```css
/* Desktop: 기본 토큰 사용 */
.member-search-input {
  max-width: var(--search-input-max-width); /* 400px */
}

/* Mobile: 토큰 오버라이드 */
@media (max-width: 767px) {
  .member-search-input {
    max-width: 100%; /* 모바일에서는 전체 너비 */
  }
}
```

---

### 9.7 실전 적용 체크리스트

#### 테이블 구현 시
- [ ] 테이블 헤더에 `--table-header-*` 토큰 적용
- [ ] 행 호버 시 `--table-row-hover-bg` 적용
- [ ] 최소 행 높이 `--table-row-min-height` 설정
- [ ] 빈 상태에 `--table-empty-*` 토큰 적용
- [ ] 페이지네이션에 `--pagination-*` 토큰 적용

#### 필터 바 구현 시
- [ ] 좌우 정렬 레이아웃 (space-between) 사용
- [ ] 필터 레이블 `--filter-label-*` 토큰 적용
- [ ] Select 너비 `--filter-select-*` 토큰 적용
- [ ] 하단 여백 `--filter-bar-margin-bottom` 적용
- [ ] 검색 입력에 `--search-input-*` 토큰 적용

#### 카드형 리스트 구현 시
- [ ] 카드 패딩 `--list-item-padding` 적용
- [ ] 카드 간 간격 `--list-item-gap` 적용
- [ ] 호버 상태 `--list-item-hover-*` 토큰 적용
- [ ] 선택 상태 `--list-item-selected-*` 토큰 적용
- [ ] 구분선에 `--divider-*` 토큰 적용

#### 접근성 체크
- [ ] 테이블 헤더에 적절한 scope 속성
- [ ] 필터 레이블과 컨트롤 연결 (for/id)
- [ ] 페이지네이션 키보드 네비게이션 가능
- [ ] 리스트 아이템 체크박스 키보드 접근 가능
- [ ] 색상만으로 정보 전달하지 않음 (아이콘 병행)

---

## 부록: 접근성 체크리스트

### A. 키보드 네비게이션
- [ ] 모든 인터랙티브 요소 Tab으로 접근 가능
- [ ] Tab 순서가 논리적 흐름을 따름
- [ ] Focus 상태 시각적으로 명확함 (Outline)
- [ ] Shift+Tab으로 역방향 이동 가능
- [ ] Enter/Space로 버튼 활성화 가능
- [ ] Esc로 모달/드롭다운 닫기 가능
- [ ] 에디터 내 화살표 키로 커서 이동 가능

### B. 스크린 리더
- [ ] 모든 폼 레이블이 입력 필드와 연결됨
- [ ] 이미지에 alt 텍스트 제공
- [ ] ARIA 레이블 적절히 사용 (aria-label, aria-labelledby)
- [ ] 동적 콘텐츠 변경 시 알림 (aria-live)
- [ ] 버튼/링크 목적이 명확함

### C. 색상 대비
- [ ] 주요 텍스트: 4.5:1 이상 (WCAG AA)
- [ ] 보조 텍스트: 4.5:1 이상
- [ ] 버튼 텍스트: 4.5:1 이상
- [ ] 아이콘: 3:1 이상
- [ ] 에러 메시지: 색상만 의존하지 않음 (아이콘 병행)

### D. 터치 타겟
- [ ] 최소 44x44px (모바일 기준)
- [ ] 인접 요소 간 충분한 간격 (8px 이상)
- [ ] 체크박스 클릭 영역 충분히 큼
- [ ] 버튼 크기 Large 사용 권장

### E. 폼 유효성 검사
- [ ] 에러 메시지가 명확하고 구체적
- [ ] 필수 필드 표시 명확 (*)
- [ ] 실시간 유효성 검사 제공
- [ ] 에러 발생 시 포커스 자동 이동
- [ ] 성공 피드백 제공

---

## 참고: 디자인 결정 근거

### 1. 왜 Ant Design을 선택했나?
- 기술 친화적 사용자 타깃: Ant Design은 개발자 도구, 백오피스에 최적화
- 데스크탑 우선: 노트북/데스크탑 환경에 강점
- 컴포넌트 완성도: 폼, 테이블, 모달 등 업무용 UI 풍부
- 커스터마이징 용이: 토큰 기반 테마 시스템

### 2. 왜 Blue 계열 Primary Color인가?
- 신뢰감, 전문성 표현
- 기술 업계에서 가장 보편적으로 선호
- Ant Design 기본 컬러로 생태계 일관성 유지
- 접근성: 색맹/색약 사용자에게 구분 용이

### 3. 왜 2-Column 레이아웃인가? (시리즈 상세)
- 좌측: 미팅 히스토리 빠른 탐색
- 우측: 노트 내용 집중 읽기/쓰기
- 노션, Confluence 등 익숙한 패턴
- 데스크탑 넓은 화면 활용

### 4. 왜 800px Max Width 에디터인가?
- 읽기 최적 라인 길이: 50~75자 (영문 기준)
- 한글: 약 30~45자가 편안
- 너무 넓으면 시선 이동 피로
- 집중력 향상: 좌우 여백으로 산만함 감소

### 5. 왜 자동 저장 1초 Debounce인가?
- 너무 짧으면: 서버 부하, 네트워크 낭비
- 너무 길면: 데이터 유실 위험
- 1초: 사용자가 타이핑 잠시 멈춘 시점 = 의미 단위 완성

### 6. 왜 "/" 명령어 팔레트인가?
- 키보드 중심 워크플로우 지원
- 마우스 이동 최소화
- 노션 사용자에게 익숙한 UX
- 마크다운 네이티브 사용자도 자연스럽게 전환

---

**문서 버전**: 1.0
**최종 업데이트**: 2025-12-29
**작성자**: Claude (AI Product UI/UX Designer)

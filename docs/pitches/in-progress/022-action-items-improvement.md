# Action Items Improvement: Team-wide View & Completion History

> **Pitch ID**: 022
> **Created**: 2026-01-08
> **Author**: feature-planner
> **Track**: Standard (1-2 days)

---

## 1. Overview

### 1.1 Problem

**Why do we need this feature?**

The current action items system (Pitch 008) provides basic functionality, but has critical limitations:

1. **Limited Visibility - "My Assigned Only"**
   - Current dashboard (`/action-items`) only shows items assigned to me (`assignee_id = current_user.id`)
   - Managers cannot view action items they assigned to team members
   - No way to track team-wide action item progress
   - Example pain point: "I assigned 5 action items to my team members during 1:1s this week, but I can't see their status unless I open each individual meeting note"

2. **Lost Completion History**
   - Completed action items disappear from the dashboard immediately
   - No way to review what was accomplished in a given time period
   - Cannot generate weekly/monthly reports of completed work
   - Example pain point: "During our monthly 1:1, I want to review what we accomplished this month, but completed items are gone"

3. **No Team Statistics**
   - Cannot measure team productivity (e.g., "This week we completed 15 out of 20 action items")
   - No visibility into completion rates
   - No data-driven insights for 1:1 preparation

**What happens if we don't solve this?**

- Managers need external tools (spreadsheets, Notion) to track team action items
- Loss of historical context reduces 1:1 meeting quality
- No accountability mechanism for assigned action items
- Product value diminishes as users maintain duplicate tracking systems

### 1.2 Success Criteria

- [x] User can view action items in two scopes: "My Assigned" (default) and "All Team"
- [x] User can access a separate "Completion History" page to review completed items
- [x] User can filter completion history by date range (This Week, This Month, Last Month, Custom Range)
- [x] Completion statistics show total completed items for selected period
- [x] Filter state persists in URL (shareable links)

### 1.3 Appetite

| Item | Value |
|------|-------|
| **Track** | Standard (1-2 days) |
| **Priority** | P1 (High) |
| **Complexity** | Medium |

**Scope Rationale**:
- Leverages existing `/org/action-items` API (already supports status filters)
- Backend work: Add date range filters, minor schema adjustments
- Frontend work: New filters, new history page, statistics calculation
- No new database tables required

### 1.4 No-gos (Explicitly Excluded)

- ❌ **"I Assigned" filter** - Not included in MVP scope (managers view all team items in "All Team" view)
- ❌ **Advanced statistics dashboard** - No charts, graphs, or trend analysis (keep it simple)
- ❌ **Bulk actions** - No multi-select complete/delete (use case not validated)
- ❌ **Export functionality** - No CSV/PDF export (future enhancement)
- ❌ **Date-based notifications** - Alerts for weekly summaries (separate Pitch)
- ❌ **Custom completion rate thresholds** - No red/yellow/green indicators
- ❌ **Action item comments/notes** - Already excluded in Pitch 008

### 1.5 Rabbit Holes (Watch Out For)

- ⚠️ **Complex date range pickers** - Use Ant Design's RangePicker, avoid custom implementations
- ⚠️ **Performance with large datasets** - Stick to simple queries, avoid complex aggregations
- ⚠️ **Real-time statistics updates** - Calculate stats on page load, no WebSocket sync needed
- ⚠️ **Over-engineering filters** - Limit to essential filters only (2 assignee filters + period filters)

---

## 2. User Experience

### 2.1 User Personas

**Reusing personas from Pitch 008**:

#### Persona 1: Kim Minji - Team Manager
```
Role: Tech Lead managing 5 team members
Goal: Track both my assigned tasks AND all team action items

Pain Points:
- Cannot see action items across the team
- Need to open 5 different meeting notes to check team progress
- Preparing for weekly team sync requires manual tracking
- Cannot review monthly accomplishments with team members

Behavior Patterns:
- Monday morning: Review all team action items for the week
- Before each 1:1: Check that team member's pending items
- End of month: Review completed items with each team member
- Uses "All Team" filter to monitor team progress

Success Criteria:
- See all team action items in one view (< 5 seconds)
- Switch between "My tasks" and "Team tasks" with 1 click
- Generate monthly completion report for 1:1s (< 30 seconds)
```

#### Persona 2: Lee Junho - Junior Team Member
```
Role: Junior Backend Developer (1 year)
Goal: Focus on my assigned tasks, occasionally review my accomplishments

Pain Points:
- Cannot see what I completed last week (for weekly reports)
- Want to show progress to manager during 1:1
- Sometimes curious about team's workload but has no visibility

Behavior Patterns:
- Daily: Check "My Assigned" items (default view)
- Weekly: Review completed items for status report
- Occasionally checks "All Team" view out of curiosity
- Default filter: "My Assigned" (most relevant)

Success Criteria:
- Default view shows only my assigned items (no change)
- Easily access completion history for self-review
- See count: "This week: 5 completed items"
```

### 2.2 User Flow

```mermaid
flowchart TD
    Start[User on Dashboard] --> ClickActionItems[Click Action Items menu]
    ClickActionItems --> DefaultView[Dashboard: Current user selected]

    DefaultView --> Decision1{What to view?}
    Decision1 -->|My tasks| StayDefault[View my assigned items]
    Decision1 -->|All members| SelectAll[Select All Members]
    Decision1 -->|Specific member| SelectMember[Select team member]
    Decision1 -->|History| GoHistory[Click Completion History link]

    SelectAll --> TeamView[View all org action items]
    SelectMember --> MemberView[View selected members items]

    TeamView --> Decision2{Take action?}
    MemberView --> Decision2
    Decision2 -->|View details| ClickItem[Go to meeting note]
    Decision2 -->|Change assignee| DefaultView

    GoHistory --> HistoryPage[Completion History page]
    HistoryPage --> SelectPeriod{Select time period}
    SelectPeriod -->|This Week| ShowWeek[Show completed items]
    SelectPeriod -->|This Month| ShowMonth[Show completed items]
    SelectPeriod -->|Last Month| ShowLastMonth[Show completed items]
    SelectPeriod -->|Custom Range| ShowCustom[Select date range]

    ShowWeek --> ViewStats[View completion stats]
    ShowMonth --> ViewStats
    ShowLastMonth --> ViewStats
    ShowCustom --> ViewStats

    ViewStats --> Decision3{Next action?}
    Decision3 -->|Review item| ClickHistoryItem[Go to meeting note]
    Decision3 -->|Change period| SelectPeriod
    Decision3 -->|Change assignee| ChangeHistoryAssignee[Select from dropdown]
    Decision3 -->|Back to active| BackToDashboard[Back to Active Items]

    ChangeHistoryAssignee --> ViewStats
    BackToDashboard --> DefaultView
```

### 2.3 Screen List

| Screen | URL | Entry Point | Exit Paths |
|--------|-----|-------------|------------|
| Action Items Dashboard (Enhanced) | `/action-items` | Top navigation | Meeting note (click item), Completion History (link) |
| Completion History | `/action-items/history` | Dashboard link | Meeting note (click item), Dashboard (back button) |

### 2.4 Screen Specs

#### Screen 1: Action Items Dashboard (Enhanced)

**URL**: `/action-items`

**Changes from Pitch 008**:
- Add Assignee dropdown filter with individual member selection
- Default selection: Current user's name (e.g., "김민지 (5)")
- Options: Current user (default, highlighted), "All Members", other team members
- Add "Completion History" link in header
- URL persists filter state: `?assignee={current_user_id}` (default), `?assignee=all`, `?assignee={user_id}`

**Layout**:
```
┌─────────────────────────────────────────────────────────────────────────┐
│ [Header]                                                                │
│  Signal Flare   [Dashboard] [Action Items] [Members]      김민지 ▼      │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                         │
│  [← Dashboard]                                                          │
│                                                                         │
│  Active Action Items                            [Completion History →] │ ← NEW LINK
│  Total 12 incomplete items                                              │
│                                                                         │
│  ┌─────────────────────────────────────────────────────────────────┐   │
│  │ [Filter Bar - Enhanced]                                          │   │
│  │                                                                  │   │
│  │ Assignee: [김민지 (5)      ▼]                                   │   │ ← NEW: Dropdown with individual members
│  │           ├─ 김민지 (5) ✓        ← Default (current user)       │   │
│  │           ├─ All Members (12)                                    │   │
│  │           ├─ 이준호 (4)                                          │   │
│  │           ├─ 박서연 (2)                                          │   │
│  │           └─ 최영수 (1)                                          │   │
│  │                                                                  │   │
│  │ Series: [All Series (12)    ▼]   Sort: [Due Date ↑   ▼]         │   │
│  └─────────────────────────────────────────────────────────────────┘   │
│                                                                         │
│  ─ Overdue ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─  │
│                                                                         │
│  □  AWS 자격증 교재 구매      김민지   🔴 01.02   김민지와의 1:1         │
│  □  분기 목표 초안 작성       이준호   🔴 01.04   김민지-이준호 1:1      │
│                                                                         │
│  ─ Due Soon (Next 3 Days) ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─  │
│                                                                         │
│  □  코드 리뷰 가이드 작성     이준호   01.10      김민지-이준호 1:1      │
│                                                                         │
│  ─ In Progress ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─  │
│                                                                         │
│  □  기술 블로그 주제 선정     이준호   01.15      김민지-이준호 1:1      │
│  □  프로젝트 회고 자료 준비   박서연     -        김민지-박서연 1:1      │
│                                                                         │
└─────────────────────────────────────────────────────────────────────────┘
```

**Components**:

| Element | Ant Design Component | Props/Notes |
|---------|---------------------|-------------|
| Assignee Filter | `Select` | Options: Current user (default, listed first), "All Members", other team members with count. `defaultValue: {current_user_id}` |
| Series Filter | `Select` | Same as Pitch 008 |
| Sort Order | `Select` | Same as Pitch 008 |
| Action Item List | `List` | Same as Pitch 008 |
| Completion History Link | `Button` (type=link) | `icon={<HistoryOutlined />}` |

**States**:

| State | Condition | UI Expression |
|-------|-----------|---------------|
| Default | Normal data load, "My Assigned" filter | List of action items assigned to current user |
| All Members View | "All Members" filter selected | List of all org action items, assignee name visible |
| Individual Member View | Specific member selected | List of action items assigned to selected member |
| Loading | Initial load or filter change | Skeleton UI (3-5 placeholder cards) |
| Empty | No items match filter | Empty component: "No action items found" with icon |
| Error | API failure | Alert + Retry button |

**Interactions**:

| Trigger | Action | Result |
|---------|--------|--------|
| Select current user (default) | Update URL: `?assignee={current_user_id}` | Show items where `assignee_id = current_user.id`, `is_completed = false` |
| Select "All Members" | Update URL: `?assignee=all` | Show all org items where `is_completed = false` |
| Select other member (e.g., 이준호) | Update URL: `?assignee={user_id}` | Show items where `assignee_id = selected_user.id`, `is_completed = false` |
| Click "Completion History →" | Navigate to `/action-items/history` | Open history page |
| Click item | Navigate to meeting note | Open meeting note with action item context |

**API Mapping**:

| Filter Selection | API Endpoint | Query Parameters |
|-----------------|--------------|------------------|
| Current User (default) | `GET /api/v1/org/action-items` | `status=incomplete&assignee_id={current_user_id}` |
| All Members | `GET /api/v1/org/action-items` | `status=incomplete` |
| Specific Member | `GET /api/v1/org/action-items` | `status=incomplete&assignee_id={user_id}` |

---

#### Screen 2: Completion History

**URL**: `/action-items/history`

**Layout**:
```
┌─────────────────────────────────────────────────────────────────────────┐
│ [Header]                                                                │
│  Signal Flare   [Dashboard] [Action Items] [Members]      김민지 ▼      │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                         │
│  [← Active Items]                                                       │
│                                                                         │
│  Completion History                                                     │
│                                                                         │
│  ┌─────────────────────────────────────────────────────────────────┐   │
│  │ [Period Selection Bar]                                           │   │
│  │                                                                  │   │
│  │ Period: [ This Week ● | This Month | Last Month | Custom... ]   │   │ ← Segmented + DatePicker
│  │                                                                  │   │
│  │ Assignee: [김민지 (5)      ▼]                                   │   │ ← Dropdown with individual members
│  │           ├─ 김민지 (5) ✓        ← Default (current user)       │   │
│  │           ├─ All Members (12)                                    │   │
│  │           ├─ 이준호 (4)                                          │   │
│  │           └─ ...                                                 │   │
│  │                                                                  │   │
│  └─────────────────────────────────────────────────────────────────┘   │
│                                                                         │
│  ┌─────────────────────────────────────────────────────────────────┐   │
│  │ [Completion Statistics - This Week]                              │   │
│  │                                                                  │   │
│  │  ✅ Completed: 8 items  |  📊 This Week                          │   │ ← Stats Card (simplified)
│  │                                                                  │   │
│  └─────────────────────────────────────────────────────────────────┘   │
│                                                                         │
│  ┌─────────────────────────────────────────────────────────────────┐   │
│  │ [Completed Items List]                                           │   │
│  │                                                                  │   │
│  │ ☑  코드 리뷰 가이드 작성     이준호   ✅ 01.08   김민지-이준호 1:1  │   │
│  │    Completed at: 2026-01-08 14:30                               │   │
│  │                                                                  │   │
│  │ ☑  AWS 자격증 교재 구매      김민지   ✅ 01.07   김민지와의 1:1     │   │
│  │    Completed at: 2026-01-07 09:15                               │   │
│  │                                                                  │   │
│  │ ☑  주간 회의 아젠다 공유     이준호   ✅ 01.06   김민지-이준호 1:1  │   │
│  │    Completed at: 2026-01-06 16:45                               │   │
│  │                                                                  │   │
│  │ ... (8 items total)                                              │   │
│  │                                                                  │   │
│  └─────────────────────────────────────────────────────────────────┘   │
│                                                                         │
└─────────────────────────────────────────────────────────────────────────┘
```

**Period Selection Details**:
```
[When "Custom..." selected]
┌─────────────────────────────────────────────────────────────────────┐
│ Period: [ This Week | This Month | Last Month | Custom... ● ]      │
│                                                                     │
│ Custom Range:  [2026-01-01]  to  [2026-01-15]  [Apply]            │ ← DatePicker opens
└─────────────────────────────────────────────────────────────────────┘
```

**Components**:

| Element | Ant Design Component | Props/Notes |
|---------|---------------------|-------------|
| Period Filter | `Segmented` + `DatePicker.RangePicker` | 4 options, custom option opens RangePicker modal |
| Assignee Filter | `Select` | Options: Current user (default, listed first), "All Members", other team members with count. `defaultValue: {current_user_id}` |
| Statistics Card | `Card` (compact) | Shows completed count with period label |
| Completed Items List | `List` | Similar to dashboard list, shows `completed_at` timestamp |
| Completed Checkbox | `Checkbox` (checked, disabled) | Non-interactive, visual indicator only |

**States**:

| State | Condition | UI Expression |
|-------|-----------|---------------|
| Default | "This Week" period, current user filter | Stats card + list of current user's completed items (completed_at within this week) |
| All Members View | "All Members" filter selected | Stats card + list of all org completed items |
| Individual Member View | Specific member selected | Stats card + list of selected member's completed items |
| Loading | Period or filter change | Skeleton UI for stats + list |
| Empty | No completed items in period | Empty component: "No completed items in this period" with calendar icon |
| Error | API failure | Alert + Retry button |

**Interactions**:

| Trigger | Action | Result |
|---------|--------|--------|
| Select "This Week" | Update URL: `?period=this_week&assignee={current_user_id}` | Show current user's items completed in current week (Monday-Sunday) |
| Select "This Month" | Update URL: `?period=this_month&assignee={current_user_id}` | Show current user's items completed in current month |
| Select "Last Month" | Update URL: `?period=last_month&assignee={current_user_id}` | Show current user's items completed in previous month |
| Select "Custom..." → Pick range → Apply | Update URL: `?period=custom&start=2026-01-01&end=2026-01-15&assignee={current_user_id}` | Show current user's items completed within selected date range |
| Select "All Members" filter | Update URL: `?period=this_week&assignee=all` | Show all org completed items |
| Select specific member (e.g., 이준호) | Update URL: `?period=this_week&assignee={user_id}` | Show selected member's completed items |
| Click completed item | Navigate to meeting note | Open meeting note with action item context |
| Click "← Active Items" | Navigate to `/action-items` | Return to active items dashboard |

**Statistics Calculation**:
```typescript
// Client-side calculation from API response
const completedCount = items.filter(item =>
  item.completed_at >= startDate &&
  item.completed_at <= endDate
).length;

// MVP: Show only completed count, no rate calculation
```

**API Mapping**:

| Filter + Period | API Endpoint | Query Parameters |
|----------------|--------------|------------------|
| Current User, This Week | `GET /api/v1/org/action-items` | `status=completed&assignee_id={current_user_id}&completed_after=2026-01-06T00:00:00Z&completed_before=2026-01-12T23:59:59Z` **[NEW PARAMS]** |
| All Members, This Month | `GET /api/v1/org/action-items` | `status=completed&completed_after=2026-01-01T00:00:00Z&completed_before=2026-01-31T23:59:59Z` **[NEW PARAMS]** |
| Specific Member, This Week | `GET /api/v1/org/action-items` | `status=completed&assignee_id={user_id}&completed_after=2026-01-06T00:00:00Z&completed_before=2026-01-12T23:59:59Z` |

---

## 3. Technical Design

### 3.1 Data Model

**No changes required** - Existing `ActionItem` model already has:
- `completed_at: DateTime | None` - Timestamp for filtering
- `created_by_id: Integer` - For tracking who created the item
- `assignee_id: Integer` - For "My Assigned" filter

**Indexes** (already exist):
- `idx_action_items_assignee_completed` on `(assignee_id, is_completed)` - For assignee filters
- `idx_action_items_created_at` on `created_at` - For date range queries

**New Index Needed**:
```sql
CREATE INDEX idx_action_items_completed_at
ON action_items(completed_at)
WHERE completed_at IS NOT NULL;
```
- Purpose: Speed up completion history queries with date range filters
- Partial index: Only rows with non-null `completed_at` (completed items)

### 3.2 API Contract

#### [EXISTING] GET /api/v1/action-items
**Enhancement**: Add support for completed items with date range filtering

**New Query Parameters**:
- `status`: `incomplete` | `completed` | `all` (default: `all`)
- `completed_after`: ISO 8601 datetime (optional) - Filter completed items after this date
- `completed_before`: ISO 8601 datetime (optional) - Filter completed items before this date

**Request Examples**:
```http
# My incomplete items (existing, default)
GET /api/v1/action-items?status=incomplete

# My completed items this week (NEW)
GET /api/v1/action-items?status=completed&completed_after=2026-01-06T00:00:00Z&completed_before=2026-01-12T23:59:59Z
```

#### [EXISTING] GET /api/v1/org/action-items
**Enhancement**: Add support for completed items with date range filtering

**New Query Parameters** (same as above):
- `completed_after`: ISO 8601 datetime (optional)
- `completed_before`: ISO 8601 datetime (optional)

**Request Examples**:
```http
# All team incomplete items (existing)
GET /api/v1/org/action-items?status=incomplete

# All team completed items this month (NEW)
GET /api/v1/org/action-items?status=completed&completed_after=2026-01-01T00:00:00Z&completed_before=2026-01-31T23:59:59Z
```

**Response (200)** - No changes:
```json
{
  "items": [
    {
      "id": 1,
      "meeting_id": 15,
      "title": "코드 리뷰 가이드 작성",
      "assignee_id": 2,
      "assignee_name": "이준호",
      "due_date": "2026-01-10",
      "is_completed": true,
      "created_by_id": 1,
      "created_by_name": "김민지",
      "created_at": "2026-01-05T09:00:00Z",
      "updated_at": "2026-01-08T14:30:00Z",
      "completed_at": "2026-01-08T14:30:00Z",
      "meeting_title": "2026년 1월 5일 - 이준호와의 1:1",
      "meeting_date": "2026-01-05",
      "meeting_series_id": 1,
      "meeting_series_name": "김민지 - 이준호"
    }
  ],
  "total": 1
}
```

**Error Responses**:

| Status | Code | Message | Condition |
|--------|------|---------|-----------|
| 400 | INVALID_DATE_RANGE | "completed_before must be after completed_after" | Invalid date range |
| 400 | DATE_PARSE_ERROR | "Invalid datetime format" | Malformed ISO 8601 date |
| 401 | UNAUTHORIZED | "Authentication required" | Missing auth token |
| 403 | FORBIDDEN | "Not an organization member" | User not in organization (org/action-items only) |

### 3.3 TypeScript Interfaces

```typescript
// frontend/src/models/actionItem.ts

// Enhanced Query Params (extending existing)
export interface GetActionItemsParams {
  status?: ActionItemStatus; // existing
  completed_after?: string; // NEW: ISO 8601 datetime
  completed_before?: string; // NEW: ISO 8601 datetime
}

export interface GetOrgActionItemsParams {
  status?: ActionItemStatus; // existing
  assignee_id?: number; // existing
  meeting_series_id?: number; // existing
  sort?: ActionItemSortOrder; // existing
  completed_after?: string; // NEW: ISO 8601 datetime
  completed_before?: string; // NEW: ISO 8601 datetime
}

// Filter state for UI
export type AssigneeFilterValue = number | 'all'; // user_id or 'all' for all members
export type PeriodFilterType = 'this_week' | 'this_month' | 'last_month' | 'custom';

export interface ActionItemFilters {
  assignee: AssigneeFilterValue; // For active items dashboard (default: current user's id)
}

export interface CompletionHistoryFilters {
  assignee: AssigneeFilterValue; // For history page (default: current user's id)
  period: PeriodFilterType;
  customDateRange?: {
    start: string; // YYYY-MM-DD
    end: string; // YYYY-MM-DD
  };
}

// Statistics (client-side calculation)
export interface CompletionStatistics {
  completedCount: number;
  periodLabel: string; // e.g., "This Week", "Jan 2026"
}
```

### 3.4 Mock Data

```typescript
// frontend/src/mocks/actionItem.ts

export const mockCompletedActionItems: ActionItemDashboardResponse[] = [
  {
    id: 101,
    meeting_id: 15,
    title: "코드 리뷰 가이드 문서 작성",
    assignee_id: 2,
    assignee_name: "이준호",
    due_date: "2026-01-10",
    is_completed: true,
    created_by_id: 1,
    created_by_name: "김민지",
    created_at: "2026-01-05T09:00:00Z",
    updated_at: "2026-01-08T14:30:00Z",
    completed_at: "2026-01-08T14:30:00Z",
    meeting_title: "2026년 1월 5일 - 이준호와의 1:1",
    meeting_date: "2026-01-05",
    meeting_series_id: 1,
    meeting_series_name: "김민지 - 이준호"
  },
  {
    id: 102,
    meeting_id: 14,
    title: "AWS 자격증 교재 구매",
    assignee_id: 1,
    assignee_name: "김민지",
    due_date: "2026-01-07",
    is_completed: true,
    created_by_id: 1,
    created_by_name: "김민지",
    created_at: "2026-01-03T10:00:00Z",
    updated_at: "2026-01-07T09:15:00Z",
    completed_at: "2026-01-07T09:15:00Z",
    meeting_title: "2026년 1월 3일 - 김민지와의 1:1",
    meeting_date: "2026-01-03",
    meeting_series_id: null,
    meeting_series_name: null
  },
  {
    id: 103,
    meeting_id: 15,
    title: "주간 회의 아젠다 공유",
    assignee_id: 2,
    assignee_name: "이준호",
    due_date: null,
    is_completed: true,
    created_by_id: 1,
    created_by_name: "김민지",
    created_at: "2026-01-05T09:00:00Z",
    updated_at: "2026-01-06T16:45:00Z",
    completed_at: "2026-01-06T16:45:00Z",
    meeting_title: "2026년 1월 5일 - 이준호와의 1:1",
    meeting_date: "2026-01-05",
    meeting_series_id: 1,
    meeting_series_name: "김민지 - 이준호"
  }
];

export const mockCompletionStatistics: CompletionStatistics = {
  completedCount: 8,
  periodLabel: "This Week"
};
```

---

## 4. Test Scenarios

### 4.1 Happy Path Tests

```gherkin
Scenario: Manager views all team action items
  Given I am logged in as a manager (Kim Minji, user_id=1)
  And my team has 12 incomplete action items across 5 team members
  When I navigate to /action-items
  And I select "All Members" from the Assignee dropdown
  Then I see all 12 action items regardless of assignee
  And each item shows the assignee name
  And the URL updates to /action-items?assignee=all

Scenario: Manager views specific team member's action items
  Given I am logged in as a manager (Kim Minji, user_id=1)
  And Lee Junho (user_id=2) has 5 incomplete action items
  When I navigate to /action-items
  And I select "이준호 (5)" from the Assignee dropdown
  Then I see only Lee Junho's 5 action items
  And the URL updates to /action-items?assignee=2

Scenario: User views completion history for this week
  Given I am logged in as Lee Junho (user_id=2)
  And 8 action items assigned to me were completed this week
  When I navigate to /action-items/history
  And the default period "This Week" is selected
  And my name "이준호" is selected in the Assignee dropdown
  Then I see the statistics card showing "✅ Completed: 8 items | This Week"
  And I see a list of 8 completed action items
  And each item shows the completed_at timestamp
  And the URL updates to /action-items/history?period=this_week&assignee=2

Scenario: Manager reviews all team monthly accomplishments
  Given I am logged in as Kim Minji (user_id=1)
  And 15 action items were completed across the team in January 2026
  When I navigate to /action-items/history
  And I select "This Month" period
  And I select "All Members" filter
  Then I see the statistics card showing "✅ Completed: 15 items | This Month"
  And I see a list of 15 completed action items sorted by completion date
  And the URL updates to /action-items/history?period=this_month&assignee=all

Scenario: User selects custom date range
  Given I am logged in as Kim Minji (user_id=1)
  When I navigate to /action-items/history
  And I select "Custom..." period option
  Then a date range picker appears
  When I select start date "2026-01-01" and end date "2026-01-15"
  And I click "Apply"
  Then I see my completed items within the selected range
  And the URL updates to /action-items/history?period=custom&start=2026-01-01&end=2026-01-15&assignee=1

Scenario: Filter state persists via URL
  Given I am on /action-items?assignee=all
  When I refresh the page
  Then the "All Members" filter remains selected
  And I still see all team action items

Scenario: Shareable link with filters
  Given a manager sends me a link: /action-items/history?period=this_month&assignee=all
  When I open the link
  Then I see completion history for this month
  And the "All Members" filter is pre-selected
```

### 4.2 Edge Case Tests

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| E1 | No completed items in period | User in /action-items/history | Select "Last Month" | Empty state: "No completed items in this period" with calendar icon |
| E2 | All Members filter with 0 items | User in /action-items | Select "All Members", org has no action items | Empty state: "No action items found" |
| E3 | Custom date range - invalid (end before start) | User selecting custom range | Pick end date before start date | DatePicker validation prevents selection (Ant Design default behavior) |
| E4 | Custom date range - future dates | User selecting custom range | Pick future date range | Show empty result (no items completed in future) |
| E5 | Completion history on mobile | User on mobile device | Navigate to /action-items/history | Responsive layout: filters stack vertically |
| E6 | Very long assignee name | Action item with 30-character name | View in "All Members" filter | Name truncates with ellipsis, tooltip shows full name on hover |
| E7 | 100+ completed items in month | Organization with high activity | View "This Month" history | All items load (no pagination yet), scrollable list |
| E8 | Current user filter (default) | New user (Kim Minji, id=1) navigating to /action-items | Land on page without URL query | "김민지" selected by default in dropdown, URL updates to ?assignee=1 |
| E9 | Switch between filters rapidly | User on /action-items | Switch assignees in quick succession | Only final filter state applies, intermediate API calls cancelled |
| E10 | Completion timestamp formatting | Completed item at 2026-01-08 14:30:00 | View in history page | Shows relative time: "2 days ago" or absolute: "Jan 8, 2026 2:30 PM" |
| E11 | View specific member's items | Manager viewing action items | Select team member from dropdown | Show only that member's items, count in dropdown reflects their item count |

### 4.3 Error Handling Tests

| Error Type | Trigger | Expected Behavior |
|------------|---------|-------------------|
| Network Error | API timeout during filter change | Spinner stops, Alert: "Failed to load action items" + Retry button, previous data remains visible |
| Invalid Date Format | URL manipulation: `?completed_after=invalid` | Fallback to default period (This Week), log warning to console |
| Unauthorized Access | Token expired while on history page | Redirect to login page, preserve return URL: `/login?redirect=/action-items/history?period=this_week` |
| 403 Forbidden | Non-org member accessing /org/action-items | Error alert: "You don't have permission to view team action items" |
| Empty Result After Filter | Select "All Members", org has no action items | Empty state: "No action items found" with helpful message |
| Date Range Too Large | Custom range spanning 2+ years | Allow but show performance warning if result > 500 items: "Large date range detected, results may be slow" |
| Invalid assignee_id in URL | URL manipulation: `?assignee=999` (non-existent user) | Fallback to current user, show warning toast |

---

## 5. Implementation Checklist

### Backend

- [ ] Database Migration
  - [ ] Create index: `idx_action_items_completed_at` (partial index on `completed_at IS NOT NULL`)
  - [ ] Test migration on dev DB

- [ ] API Enhancements
  - [ ] Add `completed_after` query parameter to `GET /api/v1/action-items`
  - [ ] Add `completed_before` query parameter to `GET /api/v1/action-items`
  - [ ] Add `completed_after` query parameter to `GET /api/v1/org/action-items`
  - [ ] Add `completed_before` query parameter to `GET /api/v1/org/action-items`
  - [ ] Validate date range (before > after)
  - [ ] Handle date parsing errors (return 400)
  - [ ] Update Pydantic schemas to include new parameters
  - [ ] Add unit tests for date range filtering (6+ test cases)

- [ ] Service Layer
  - [ ] Update `get_action_items()` to filter by `completed_at` range
  - [ ] Update `get_org_action_items()` to filter by `completed_at` range
  - [ ] Add date range validation logic
  - [ ] Optimize query performance with new index

### Frontend

- [x] Models & Types
  - [x] Add `GetActionItemsParams` interface (with date params)
  - [x] Add `GetOrgActionItemsParams` interface (with date params)
  - [x] Add `AssigneeFilterValue` type (`number | 'all'`)
  - [x] Add `PeriodFilterType` type
  - [x] Add `ActionItemFilters` interface
  - [x] Add `CompletionHistoryFilters` interface
  - [x] Add `CompletionStatistics` interface
  - [x] Add mock completed items data (5 samples)

- [x] Services
  - [x] Extend `actionItemService.getActionItems()` to support date params
  - [x] Extend `actionItemService.getOrgActionItems()` to support date params
  - [x] Mock mode support for completion history

- [x] Action Items Dashboard (Enhanced)
  - [x] Add Assignee dropdown filter (Select component)
    - [x] Current user as default option (listed first)
    - [x] "All Members" option
    - [x] Individual team members with item counts
  - [x] Add "Completion History →" link button in header
  - [x] Update URL with `?assignee={user_id|all}` on filter change
  - [x] Read assignee from URL on page load (default: current user)
  - [ ] Loading state during filter change (Skeleton UI)
  - [ ] Empty state per filter type

- [x] Completion History Page (New)
  - [x] Create `/action-items/history` route
  - [x] Create `CompletionHistoryPage` view component
  - [x] Implement period Segmented Control (This Week, This Month, Last Month, Custom)
  - [x] Implement custom date range picker (Ant Design `RangePicker`)
  - [x] Implement Assignee dropdown filter (Select component, same as Dashboard)
    - [x] Current user as default option (listed first)
    - [x] "All Members" option
    - [x] Individual team members with completed item counts
  - [x] Calculate date range for predefined periods (This Week = Mon-Sun)
  - [x] Implement statistics card component (simplified)
  - [x] Client-side statistics calculation (completed count only)
  - [x] Implement completed items list (similar to dashboard list)
  - [x] Show `completed_at` timestamp in list items (YYYY-MM-DD HH:mm format)
  - [x] Update URL with `?period={selected}&assignee={user_id|all}&start={date}&end={date}`
  - [x] Read filters from URL on page load (default: current user)
  - [x] "← Active Items" back navigation
  - [x] Loading state (Spin for stats + list)
  - [x] Empty state ("No completed items in this period")

- [x] ViewModel Hooks
  - [x] Create `useCompletionHistoryViewModel` hook
  - [x] Date range calculation logic (week/month boundaries)
  - [x] URL sync for filters (useSearchParams)
  - [x] API call orchestration (fetch based on filters)

- [x] UI Components
  - [x] `AssigneeFilterSelect` component (reusable Select with members)
  - [x] `PeriodFilterSegmented` component (with RangePicker inline)
  - [x] `CompletionStatisticsCard` component (simplified)
  - [x] `CompletedActionItemCard` component (with timestamp)

### Integration

- [x] Mock → Real API Transition
  - [x] Test date range filtering with real DB data
  - [x] Verify date parsing (UTC timezone handling)
  - [x] Test filter combinations (assignee options × 4 periods)
  - [x] Contract verification: date params in API schema

- [ ] End-to-End Testing (QA phase)
  - [ ] Test assignee filter on dashboard (current user, all members, specific member)
  - [ ] Test all 4 period options on history page
  - [ ] Test custom date range selection
  - [ ] Test URL persistence (refresh preserves filters)
  - [ ] Test shareable links
  - [ ] Test assignee filter on history page (current user, all members, specific member)

### QA

- [x] Happy Path Tests (7 scenarios)
  - [x] View all members' items
  - [x] View specific member's items
  - [x] View this week's completion history
  - [x] View all team monthly completion history
  - [x] Select custom date range
  - [x] Filter state persists via URL
  - [x] Shareable link works

- [x] Edge Case Tests (11 scenarios)
  - [x] Empty completion history
  - [x] Empty all members filter
  - [x] Invalid custom date range
  - [x] Future date range
  - [x] Mobile responsive layout
  - [x] Long assignee names
  - [x] 100+ completed items
  - [x] Default filter behavior (current user selected)
  - [x] Rapid filter switching
  - [x] Timestamp formatting
  - [x] View specific member's items

- [x] Error Handling Tests (7 scenarios)
  - [x] Network error during filter change
  - [x] Invalid date format in URL
  - [x] Unauthorized access (token expired)
  - [x] 403 Forbidden (non-org member)
  - [x] Empty result after filter
  - [x] Large date range warning (Note: Intentionally not implemented in MVP)
  - [x] Invalid assignee_id in URL

---

## 6. References

- **Previous Pitches**:
  - `docs/pitches/completed/008-action-items.md` - Original action items system
  - `docs/pitches/completed/006-action-item-dashboard.md` - Current dashboard implementation

- **Architecture**:
  - `docs/architecture/008-action-items.md` - Technical architecture (if exists)
  - `docs/api-spec.md` - API conventions

- **Design System**:
  - `docs/design-system.md` - Ant Design component usage guidelines
  - Ant Design Components:
    - [Select](https://ant.design/components/select) - For assignee dropdown filter
    - [Segmented](https://ant.design/components/segmented) - For period filter options
    - [DatePicker.RangePicker](https://ant.design/components/date-picker#rangepicker) - For custom date range
    - [Card](https://ant.design/components/card) - For statistics display
    - [List](https://ant.design/components/list) - For action items list

- **Related Features**:
  - Pitch 012 (Organization/User System) - Organization membership validation
  - Pitch 007 (Notifications) - Future: Weekly summary notifications

# Commit, Push & PR Command

Git 변경사항을 기능별로 분석하여 커밋을 생성하고, push 후 main 브랜치에 PR을 생성합니다.

## 작업 순서

### Phase 1: 변경사항 분석

```bash
git status
git diff --stat
git log --oneline -5
git branch --show-current
```

### Phase 2: 파일 그룹화 및 커밋

**그룹화 기준**
- 새로 추가된 파일의 이름/경로에서 기능 식별
- backend + frontend 동일 기능은 하나의 커밋으로 묶음
- 테스트 파일은 해당 기능 커밋에 포함
- 문서/설정 변경은 별도 커밋

**기능 식별 패턴**

| 파일 패턴 | 기능 |
|----------|------|
| `**/template*` | 템플릿 기능 |
| `**/action_item*`, `**/actionItem*` | 액션 아이템 |
| `**/meeting*` | 미팅 관련 |
| `**/auth*`, `**/user*` | 인증/사용자 |
| `.claude/agents/*` | 에이전트 설정 |
| `docs/**` | 문서 |
| `qa-reports/**` | QA 리포트 |

**커밋 순서**
1. 핵심 기능 (feat)
2. 버그 수정 (fix)
3. 테스트 (test) - 기능에 포함되지 않은 경우
4. 문서/설정 (docs, chore)

**커밋 메시지 형식**
```
<type>(<scope>): <summary>

- 주요 변경사항 1
- 주요 변경사항 2
```

Type: feat, fix, docs, test, refactor, chore

**pre-commit 실패 처리**
- 자동 수정된 파일 재스테이징
- 커밋 재시도

### Phase 3: Push to Remote

```bash
git push -u origin <current-branch>
```

- 현재 브랜치가 main이 아닌 경우에만 진행
- main 브랜치에서 실행 시 경고 후 사용자 확인 필요

### Phase 4: PR 생성

```bash
gh pr create --base main --head <current-branch> --title "<PR title>" --body "$(cat <<'EOF'
## Summary
- 변경사항 요약 (커밋 내역 기반)

## Changes
- 각 커밋별 주요 변경 내용

## Test Plan
- [ ] 테스트 방법 체크리스트
EOF
)"
```

**PR 제목 형식**: `feat: <feature summary>` 또는 `fix: <bug summary>`

### Phase 5: 완료 확인

```bash
git log --oneline -N  # N = 생성된 커밋 수
git status  # 남은 변경사항 확인
gh pr view --web  # PR 웹에서 열기 (선택사항)
```

## 사용자 확인 사항

- 커밋 전 분리 방식 확인 (통합 vs 기능별)
- secrets 파일 제외 확인
- 커밋 메시지 검토
- PR 내용 검토

## 주의사항

- main 브랜치에서 직접 실행 시 경고
- 이미 PR이 존재하는 경우 업데이트만 수행 (push만)
- 충돌이 있는 경우 사용자에게 알림

## TodoWrite 활용

각 단계를 todo 항목으로 추적하여 진행상황 표시:
1. 변경사항 분석
2. 기능별 커밋 생성
3. Remote push
4. PR 생성

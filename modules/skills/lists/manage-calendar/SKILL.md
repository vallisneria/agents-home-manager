---
name: manage-calendar
description: MUST read this skill when managing calendar.
---

## 캘린더 동기화

이 시스템에서는 `pimsync`를 사용하여 사용자의 캘린더를 `~/.local/share/calendar`에 동기화하고 있습니다.

일정 데이터는 iCalendar(.ics) 형식으로 저장됩니다.

### 주요 명령어 

- `pimsync sync`: 캘린더를 한 번 동기화합니다.
- `pimsync discover`: 캘린더 목록을 조회합니다.

그 밖의 명령어는 `--help`를 참조하세요.

## 주의사항

Apple Calendar는 이동 시간을 `X-APPLE-TRAVEL-DURATION`이라는 비표준 속성에 저장합니다.
일정을 분석할 때 이동 시간도 고려하세요.

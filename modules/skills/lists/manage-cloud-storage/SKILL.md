---
name: manage-cloud-storage
description: MUST read this skill when accessing cloud storage.
---

# 클라우드 저장소 관리

이 시스템에서는 `rclone`을 사용하여 클라우드 저장소에 접근할 수 있습니다.

## 주요 명령어

- `rclone listremotes`: 연결된 저장소 목록 조회
- `rclone lsf`: 파일 및 디렉터리 목록 조회
- `rclone copy`: 파일 복사
- `rclone cat`: 파일 내용 조회

그 밖의 명령어는 `--help`를 참조하세요.

## 주의사항

- 필요한 파일만 다운로드합니다.
- 사용자 승인 없이 원격 파일을 수정하거나 삭제하지 마세요.
- 사용자 승인 없이 `rclone sync`를 실행하지 마세요.
- 인증 정보 및 토큰을 열람하거나 외부에 노출하지 마세요.

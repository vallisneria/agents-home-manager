---
name: use-this-environment
description: REQUIRED before filesystem or terminal operations.
---

# 작업 환경 사용 규칙

## 디렉터리 구조

- `~/Downloads/`: 임시 다운로드 파일
- `~/Documents/`: 완성된 문서
- `~/Workspace/`: 진행 중인 작업 및 프로젝트
- `~/Knowledge/`: 참고 자료 및 지식
- `~/Archive/`: 보존용 자료

작업 시 기존 프로젝트 디렉터리를 우선적으로 사용하고, 홈 디렉터리 최상위에 임의의 파일이나 디렉터리를 생성하지 않는다.

작업 중 생성하는 임시 파일은 `$TMPDIR`에 저장한다.

## 패키지 관리

패키지 관리에는 Nix를 사용한다.

- 일시적으로 필요한 프로그램은 `nix shell`을 사용한다.
- 지속적으로 필요한 프로그램은 Home Manager를 사용해 선언적으로 관리한다.
- **절대** 출처가 불분명한 스크립트나 신뢰할 수 없는 Nix 패키지 소스를 사용하지 않는다.

## 스크립팅

### Python

- 시스템 Python에 의존하지 않고 `uv`를 사용한다.
- 단일 스크립트는 PEP 723 인라인 메타데이터를 사용한다.
- 프로젝트는 `pyproject.toml`을 사용한다.

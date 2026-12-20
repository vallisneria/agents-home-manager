# Agent's Home Manager

에이전트가 사용할 작업 환경을 선언적으로 관리하는 저장소.

## 실행 환경

- Apple Silicon Mac
- Nix 및 Home Manager
- `hermes` 사용자 계정

## 적용 방법

1. `personal.example.nix`를 `personal.nix`로 복사하고 설정한다.
2. 필요한 인증 정보를 macOS Keychain에 등록한다.
  ```sh
  # Apple 사이트에서 발급한 앱 전용 암호를 입력합니다.
  security add-generic-password \
      -a "hermes" \
      -s "icloud-email-password" \
      -w
  
  security add-generic-password \
      -a "hermes" \
      -s "icloud-calendar-password" \
      -w
  ```
3. `make build && make switch`를 실행한다.

## 작성 규칙

- 설정이 Nix 코드만으로 완결되면 단일 `.nix` 파일을 사용한다.
- 외부 설정 파일이나 스크립트가 필요하면 모듈 전용 디렉터리를 생성하고 `default.nix`를 진입점으로 사용한다.
- 모듈 전용 리소스는 해당 모듈 디렉터리에 배치한다.
- 여러 모듈에서 실제로 공유하는 리소스만 별도로 분리한다.
- Home Manager가 전용 모듈을 제공하는 프로그램은 해당 모듈을 우선 사용하고, `home.packages`를 통해 중복 설치하지 않는다.
- 비밀번호, API 키 등 인증 정보를 Nix 코드나 설정 파일에 직접 기록하지 않는다.

## 관리 규칙

- 지속적으로 사용하는 프로그램은 Home Manager를 통해 관리한다. 
  일시적으로 필요한 프로그램은 `nix shell`을 사용한다.
- 패키지 구성 변경과 `flake.lock` 업데이트는 분리한다.
- 일반적인 패키지 업데이트에서 `home.stateVersion`을 변경하지 않는다.
- 구성 변경 후 활성화하기 전에 빌드 및 검증을 수행한다.
- 기존에 실행 중인 서비스에 불필요한 영향을 주지 않는다.
- 변경 사항이 안정적으로 적용되기 전에는 이전 세대를 삭제하지 않는다.

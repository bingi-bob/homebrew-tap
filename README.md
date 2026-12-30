# homebrew-tap

QuickVOD(치지직·OBS 녹화본용 컷 편집 및 자동 자막 앱)의 macOS 설치 파일을 배포하는 Homebrew tap입니다.

## 설치

Apple Silicon(M1 이후) 맥에서 터미널에 다음 명령을 실행합니다.

```bash
brew install --cask bingi-bob/tap/quickvod
```

설치가 끝나면 Launchpad 또는 응용 프로그램 폴더에서 QuickVOD를 실행합니다.
이 앱에는 Apple 개발자 서명과 공증이 없으며, 설치 과정에서 격리 속성을 제거하므로 첫 실행 시 차단되지 않습니다.

## 업데이트

```bash
brew upgrade --cask quickvod
```

## 제거

```bash
brew uninstall --cask quickvod
```

## 직접 내려받기

Homebrew를 사용하지 않는 경우 [릴리스](https://github.com/bingi-bob/homebrew-tap/releases/latest)에서 `QuickVOD.dmg`를 내려받아 설치한 뒤 다음 명령을 한 번 실행합니다.

```bash
xattr -dr com.apple.quarantine /Applications/QuickVOD.app
```

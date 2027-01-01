#!/bin/bash
# Cask 정의 파일을 출력한다.
# 사용: scripts/make_cask.sh <버전> <sha256> [내려받기 주소] [토큰] > Casks/quickvod.rb
#   버전: v 없이 (예: 0.1.1)
#   내려받기 주소: 생략하면 이 저장소 릴리스의 QuickVOD.dmg
#   토큰: Cask 이름. 생략하면 quickvod (검증용으로 다른 이름을 쓸 때만 지정)
#   CASK_STYLE=classic 이면 설치 후 단계를 postflight 블록으로 작성한다(기본: steps).
set -euo pipefail
VERSION="$1"
SHA="$2"
DEFAULT_URL='https://github.com/bingi-bob/homebrew-tap/releases/download/v#{version}/QuickVOD.dmg'
URL="${3:-$DEFAULT_URL}"
TOKEN="${4:-quickvod}"

if ! [[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "버전 형식이 올바르지 않습니다: '$VERSION' (v 없이 입력합니다. 예: 0.1.5)" >&2; exit 1
fi
if ! [[ "$SHA" =~ ^[0-9a-f]{64}$ ]]; then
  echo "sha256 값이 올바르지 않습니다: '$SHA'" >&2; exit 1
fi

# depends_on macos: QuickVOD.app의 LSMinimumSystemVersion(15.0)과 같은 최소 버전이다.
#   현재 Homebrew에서는 기호만 쓰면 「이 버전 이상」을 뜻한다(">= :sequoia" 문자열 형식은 사용 중단 경고가 표시된다).
cat <<RUBY
cask "$TOKEN" do
  version "$VERSION"
  sha256 "$SHA"

  url "$URL"
  name "QuickVOD"
  desc "VOD cut editor with automatic Korean subtitles"
  homepage "https://github.com/bingi-bob/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "QuickVOD.app"

RUBY
# Apple 개발자 서명과 공증이 없는 앱이므로, 설치 후 격리 속성을 제거해 첫 실행 차단을 막는다.
# 다른 확장 속성은 유지하도록 격리 속성(com.apple.quarantine)만 제거한다.
# 격리 속성이 없는 파일이 있으면 xattr -d가 0이 아닌 값으로 종료할 수 있으므로, 이 단계의 실패가 설치 실패로
# 이어지지 않도록 must_succeed: false를 지정한다.
if [ "${CASK_STYLE:-steps}" = "classic" ]; then
cat <<'RUBY'
  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/QuickVOD.app"],
                   sudo:         false,
                   must_succeed: false
  end
RUBY
else
cat <<'RUBY'
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/QuickVOD.app"],
        sudo:         false,
        must_succeed: false
  end
RUBY
fi
# uninstall quit: 제거하거나 업그레이드할 때 실행 중인 QuickVOD를 먼저 종료한다(값은 quickvod.spec의 bundle_identifier).
cat <<'RUBY'

  uninstall quit: "app.quickvod"

  zap trash: [
    "~/.quickvod",
  ]
end
RUBY

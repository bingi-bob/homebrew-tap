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

cat <<RUBY
cask "$TOKEN" do
  version "$VERSION"
  sha256 "$SHA"

  url "$URL"
  name "QuickVOD"
  desc "VOD cut editor with automatic Korean subtitles"
  homepage "https://github.com/bingi-bob/homebrew-tap"

  depends_on arch: :arm64

  app "QuickVOD.app"

RUBY
# Apple 개발자 서명과 공증이 없는 앱이므로, 설치 후 격리 속성을 제거해 첫 실행 차단을 막는다.
if [ "${CASK_STYLE:-steps}" = "classic" ]; then
cat <<'RUBY'
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/QuickVOD.app"],
                   sudo: false
  end
RUBY
else
cat <<'RUBY'
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-cr", "{{appdir}}/QuickVOD.app"],
        sudo: false
  end
RUBY
fi
cat <<'RUBY'

  zap trash: [
    "~/.quickvod",
  ]
end
RUBY

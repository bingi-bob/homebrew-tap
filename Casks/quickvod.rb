cask "quickvod" do
  version "0.1.7"
  sha256 "25fa7ae0643c2f5c465301e2971ccd008911e5bf7f03a121d704dd9a138b6f31"

  url "https://github.com/bingi-bob/homebrew-tap/releases/download/v#{version}/QuickVOD.dmg"
  name "QuickVOD"
  desc "VOD cut editor with automatic Korean subtitles"
  homepage "https://github.com/bingi-bob/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "QuickVOD.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/QuickVOD.app"],
        sudo:         false,
        must_succeed: false
  end

  uninstall quit: "app.quickvod"

  zap trash: [
    "~/.quickvod",
  ]
end

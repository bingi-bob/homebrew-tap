cask "quickvod" do
  version "0.1.10"
  sha256 "bce4e68d8c62d01df00d0d31783d2cd775023392245547095bb633c202ed939f"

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

cask "quickvod" do
  version "0.1.6"
  sha256 "7ced4261f137ce00736a8fe02390dbe1218f58f2a435509ce81c715f1b22aa57"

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

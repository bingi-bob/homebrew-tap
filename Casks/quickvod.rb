cask "quickvod" do
  version "0.1.9"
  sha256 "ce4d0205d71aa6f9a42030679be6268b38de374e74e63ff3900f5714f5feb0b8"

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

cask "quickvod" do
  version "0.1.5"
  sha256 "acf632afe847dec4e8d51444930e552e2f6e2e45800586d2efd578e7afbff6bc"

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

cask "quickvod" do
  version "0.1.1"
  sha256 "9ee761f77174dac7cd6cc571a492c1b085e2e3a5e8f1629c97793ff83d12b984"

  url "https://github.com/bingi-bob/homebrew-tap/releases/download/v#{version}/QuickVOD.dmg"
  name "QuickVOD"
  desc "VOD cut editor with automatic Korean subtitles"
  homepage "https://github.com/bingi-bob/homebrew-tap"

  depends_on arch: :arm64

  app "QuickVOD.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-cr", "{{appdir}}/QuickVOD.app"],
        sudo: false
  end

  zap trash: [
    "~/.quickvod",
  ]
end

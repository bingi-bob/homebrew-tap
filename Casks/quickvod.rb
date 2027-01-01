cask "quickvod" do
  version "0.1.3"
  sha256 "b76c8e265bdbf82b951c2d8ede157ea37a235d69a7dead4a36403f4429d21325"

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

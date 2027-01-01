cask "quickvod" do
  version "0.1.2"
  sha256 "0b0ae4c4bbc3d9fa1cd6b75c5159fd46f9757c2097ed9d2bbd697b9929405f4c"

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

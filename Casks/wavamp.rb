cask "wavamp" do
  version "1.0.0"
  sha256 "f77f99d774c43c3cb46091436935c3171fab74628912d69d3aa0b50df9f967b2"

  url "https://github.com/erikgv2024/homebrew-tap/releases/download/v#{version}/Wavamp-#{version}.dmg"
  name "Wavamp"
  desc "Reproductor de audio retro modular para macOS con soporte .wsz, Google Drive y DSP"
  homepage "https://github.com/erikgv2024/homebrew-tap"

  depends_on arch: :arm64

  app "Wavamp.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Wavamp.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/wavamp",
  ]
end

cask "wavamp" do
  version "1.2.0"
  sha256 "6e5eca042b79f415d782e465c74be2cc7254f78124437f9e15d1b099bfe68c1d"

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

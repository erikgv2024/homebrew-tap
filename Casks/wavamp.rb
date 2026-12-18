cask "wavamp" do
  version "1.0.0"
  sha256 "7d6634917a4bf9d762b249a9fca0b9b5f2a57330ef6ef3955079e36030277ee4"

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

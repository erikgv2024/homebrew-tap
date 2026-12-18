cask "wavamp" do
  version "1.1.0"
  sha256 "2b880397fc65f3b55f3ade219ace794ca5fbf0653c65523f6254efd791db25e3"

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

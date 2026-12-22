cask "wavamp" do
  version "1.4.0"
  sha256 "07da2e2893aa73941b61e945e4ad739ffdaeaef6829b8f3d95a47dc6263d7067"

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

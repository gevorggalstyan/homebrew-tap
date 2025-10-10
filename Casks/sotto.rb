cask "sotto" do
  version "0.3.1"
  sha256 "db05e580458cd6b279a7caa1c7780d54f4291233cd199d2935f291ed99124b53"

  url "https://github.com/gevorggalstyan/sotto/releases/download/v#{version}/Sotto_#{version}_aarch64.dmg"
  name "Sotto"
  desc "Voice transcription for macOS using local Whisper AI"
  homepage "https://github.com/gevorggalstyan/sotto"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"
  depends_on arch: :arm64

  app "Sotto.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Sotto.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/am.galstyan.sotto",
    "~/Library/Preferences/am.galstyan.sotto.plist",
  ]
end

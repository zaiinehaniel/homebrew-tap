cask "dayshift" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "3a425edbf730ccd2546de52851565e71b9bdc782c45a4ed3dcc38078b9e38ec5",
         intel: "4263aa7630b81f33d88c0f0a1520137659d4e26fcf63568f8d72cfe847404b0f"

  url "https://github.com/zaiinehaniel/dayshift/releases/download/v#{version}/Dayshift_#{version}_#{arch}.dmg"
  name "Dayshift"
  desc "Runs coding agents (Claude Code, Codex) in parallel tasks with native approvals"
  homepage "https://github.com/zaiinehaniel/dayshift"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Dayshift.app"

  # Ainda sem assinatura da Apple: tira a quarentena para o macOS abrir o app sem aviso.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Dayshift.app"]
  end

  zap trash: [
    "~/Library/Application Support/sh.dayshift.app",
    "~/Library/Caches/sh.dayshift.app",
    "~/Library/Preferences/sh.dayshift.app.plist",
    "~/Library/WebKit/sh.dayshift.app",
  ]
end

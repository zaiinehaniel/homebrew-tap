cask "dayshift" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.1"
  sha256 arm:   "a0bcdee8beb54ce1d6e8c9301de815a5266507f290fc3cf35e02280269b24f61",
         intel: "c3a52bbd3663da8c84bc2db3202ca3680c619705c5d554f7d58647e4fbee1efe"

  url "https://github.com/zaiinehaniel/dayshift/releases/download/v#{version}/Dayshift_#{version}_#{arch}.dmg"
  name "Dayshift"
  desc "Runs Claude Code in parallel tasks with native approvals"
  homepage "https://github.com/zaiinehaniel/dayshift"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Dayshift.app"
  binary "#{appdir}/Dayshift.app/Contents/Resources/dayshift"

  # Ainda sem assinatura da Apple: tira a quarentena antes de mover o app, para o macOS abrir sem aviso.
  preflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "Dayshift.app"],
        chdir:          ".",
        must_succeed:   false,
        writable_paths: ["Dayshift.app"]
  end

  zap trash: [
    "~/Library/Application Support/sh.dayshift.app",
    "~/Library/Caches/sh.dayshift.app",
    "~/Library/Preferences/sh.dayshift.app.plist",
    "~/Library/WebKit/sh.dayshift.app",
  ]
end

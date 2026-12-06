cask "dayshift" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "63efedf3088dea1f3a46152c8ee98d81e2b2ec51a36e4bd234858d1f1603a669",
         intel: ""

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

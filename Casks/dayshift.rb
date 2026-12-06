cask "dayshift" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.2"
  sha256 arm:   "a64cbc3bf7ce71866ae0fbec75f3495d9994eb984aedf23e550496741863a52f",
         intel: "7a190eabe0bd646467f8bc8c256827ca799fca4757299027881fa3752c903717"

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

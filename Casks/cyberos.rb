# TASK-APP-006: Homebrew Cask manifest for CyberOS.
#
# Hosted in CyberSkill's own tap after homebrew-cask (the official monorepo) declined
# inclusion: see https://github.com/Homebrew/homebrew-cask/pull/276270 ("we'll pass on
# inclusion in homebrew-cask for now, host in your own Tap").
#
# version + sha256 are re-derived from the actual GitHub Release artifact by
# release-pkgmgr-pr.yml in cyberskill-official/cyberos (never hand-typed), then copied
# here as-is.
#
# depends_on formula: "cyberos-cli" pulls in the Layer 1 CLI (a different product that
# happens to share the "cyberos" name upstream, see Formula/cyberos-cli.rb) alongside
# the app, by request: one "brew install --cask cyberos" installs both.
#
# zap trash: paths are PLAUSIBLE CANDIDATES derived from the confirmed Tauri identifier
# (os.cyberskill.world.desktop), NOT confirmed-observed paths.
cask "cyberos" do
  version "1.0.9"
  sha256 "a410d0208720fd69491b6e5b2c752f5110c2c7bb7c2f1a18bb2d9f4f11df3573"

  url "https://github.com/cyberskill-official/cyberos/releases/download/v#{version}/CyberOS_#{version}_universal.dmg"
  name "CyberOS"
  desc "CyberSkill's desktop client — Turn Your Will Into Real"
  homepage "https://os.cyberskill.world/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "cyberos-cli"

  app "CyberOS.app"

  zap trash: [
    "~/Library/Application Support/CyberOS",
    "~/Library/Preferences/os.cyberskill.world.desktop.plist",
  ]
end

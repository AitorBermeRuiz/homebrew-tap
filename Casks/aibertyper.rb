cask "aibertyper" do
  version "0.7.1"
  sha256 "d631b11c6ddf29f4312efaead8cfae04852a54561959b4d093cd8179f9656251"

  url "https://github.com/AitorBermeRuiz/AiberTyper/releases/download/v#{version}/AiberTyper-#{version}.zip"
  name "AiberTyper"
  desc "Typing practice from the menu bar"
  homepage "https://github.com/AitorBermeRuiz/AiberTyper"

  depends_on macos: :sonoma

  app "AiberTyper.app"

  # Not notarized by Apple yet: without this, Gatekeeper refuses to open the downloaded app.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/AiberTyper.app"]
  end

  caveats <<~TEXT
    AiberTyper is not notarized by Apple yet, so this cask removes the
    download quarantine flag from the app after installing it.
  TEXT

  zap trash: [
    "~/Library/Application Support/AiberTyper",
    "~/Library/Preferences/com.aiber.AiberTyper.plist",
    "~/Library/Application Support/AitorTyper",
    "~/Library/Preferences/com.aitor.AitorTyper.plist",
  ]
end

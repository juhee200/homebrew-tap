cask "snowpals" do
  version "1.6.1"
  sha256 "8826e1943f148c08ce8382f02e8260fcac3f4e0db578a6cf9b531b72cdfaf534"

  url "https://github.com/juhee200/snow-pals/releases/download/v#{version}/SnowPals-#{version}.dmg"
  name "SnowPals"
  name "눈친구"
  desc "Menu bar app with falling snow and walking characters on your windows"
  homepage "https://github.com/juhee200/snow-pals"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "SnowPals.app"

  postflight_steps do
    # Remove the quarantine attribute because this app is ad-hoc signed without an Apple Developer certificate.
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/SnowPals.app"]
  end

  uninstall quit: "local.snowpals"

  zap trash: [
    "~/Library/Application Support/SnowPals",
    "~/Library/Preferences/local.snowpals.plist",
  ]

  caveats <<~EOS
    SnowPals runs in the menu bar with no Dock icon.
    Switch themes from the menu bar, or drop transparent PNGs into the custom character folder.
  EOS
end

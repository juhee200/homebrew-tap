cask "snowpals" do
  version "1.6.0"
  sha256 "34e328a2347551e9e5f6aef545a9283f9463e88c741c8cc2b850d35fc49d811d"

  url "https://github.com/juhee200/SnowPals/releases/download/v#{version}/SnowPals-#{version}.dmg"
  name "눈친구"
  name "SnowPals"
  desc "Menu bar app with falling snow and walking characters on your windows"
  homepage "https://github.com/juhee200/SnowPals"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "SnowPals.app"

  postflight_steps do
    # 개발자 인증서 없이 ad-hoc 서명한 앱이라, Gatekeeper가 실행을 막지 않도록 quarantine 속성을 지운다.
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/SnowPals.app"]
  end

  uninstall quit: "local.snowpals"

  zap trash: [
    "~/Library/Application Support/SnowPals",
    "~/Library/Preferences/local.snowpals.plist",
  ]

  caveats <<~EOS
    실행하면 메뉴 막대에 아이콘이 나타납니다.
    메뉴의 '캐릭터 그림 폴더 열기'에 배경이 투명한 PNG를 넣으면 커스텀 캐릭터를 쓸 수 있습니다.
  EOS
end

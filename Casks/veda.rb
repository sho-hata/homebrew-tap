cask "veda" do
  version "1.0.0"
  sha256 "b695dd72de073a82af69133d958e14c532fbcc45b26d49d9000aaad37d40b317"

  url "https://github.com/sho-hata/veda/releases/download/v#{version}/Veda.dmg"
  name "Veda"
  desc "トランザム発動＆ウィンドウ残像エフェクトを備えた macOS 向けポモドーロタイマー"
  homepage "https://github.com/sho-hata/veda"

  depends_on macos: ">= :sonoma"

  app "Veda.app"

  zap trash: [
    "~/Library/Preferences/com.sho-hata.veda.plist",
  ]

  caveats <<~EOS
    Veda はアドホック署名で配布されています。
    初回起動時に macOS の警告（「壊れているため開けません」等）が表示された場合は、以下を実行してください:
      xattr -cr /Applications/Veda.app

    また、他アプリのウィンドウにも実画面のトランザム残像を適用するには、
    起動後のセットアップ画面（⌘,）から「画面収録」を許可してください。
  EOS
end

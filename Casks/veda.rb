cask "veda" do
  version "1.0.2"
  sha256 "29da0e46758a0b102b5a43930d3634dc58e123f654da6d935547dc715066eb29"

  url "https://github.com/sho-hata/veda/releases/download/v#{version}/Veda.dmg"
  name "Veda"
  desc "トランザム発動＆ウィンドウ残像エフェクトを備えた macOS 向けポモドーロタイマー"
  homepage "https://github.com/sho-hata/veda"

  depends_on macos: ">= :sonoma"

  app "Veda.app"

  # アドホック署名のため、Gatekeeper に起動を止められないよう隔離属性を外す
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Veda.app"]
  end

  zap trash: [
    "~/Library/Preferences/com.sho-hata.veda.plist",
  ]

  caveats <<~EOS
    Veda はアドホック署名で配布されています。
    インストール時に隔離属性を外しているため、通常はそのまま起動できます。

    他アプリのウィンドウにも実画面のトランザム残像を適用するには、
    起動後のセットアップ画面（⌘,）から「画面収録」を許可してください。
  EOS
end

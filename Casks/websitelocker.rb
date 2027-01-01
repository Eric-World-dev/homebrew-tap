cask "websitelocker" do
  version "2.1.9"
  sha256 "2ac3814985e4c0141ccecb520ef17ed46f44957d86ada84dee301988908948c4"

  url "https://websitelocker.app/download/websitelocker-macos.dmg"
  name "WebSite Locker"
  desc "Local-offline website, short-video, and app blocker with attention ledger"
  homepage "https://websitelocker.app/macos"

  livecheck do
    url "https://websitelocker.app/api/macos-meta"
    regex(/"version"\s*:\s*"(\d+(?:\.\d+)+)"/i)
  end

  auto_updates true
  depends_on macos: :ventura

  app "WebSiteLocker.app"

  zap trash: "~/Library/Application Support/WebSiteLocker"
end

cask "websitelocker" do
  version "2.1.8"
  sha256 "562db2cd6f5ce96e2332b824eb56d3688adccf740bdb3a219ea2f66c746d7418"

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

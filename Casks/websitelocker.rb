cask "websitelocker" do
  version "2.1.5"
  sha256 "1de1599b41938d623b6a2a3a8e465545727048cbe7a637161657d16dd098b861"

  url "https://websitelocker.app/download/websitelocker-macos.dmg"
  name "WebSite Locker"
  desc "Local-offline website, short-video, and app blocker with attention ledger"
  homepage "https://websitelocker.app/macos"

  livecheck do
    url "https://websitelocker.app/api/macos-meta"
    regex(/"version"\s*:\s*"(\d+(?:\.\d+)+)"/i)
  end

  depends_on macos: :ventura

  auto_updates true
  app "WebSiteLocker.app"

  zap trash: [
    "~/Library/Application Support/WebSiteLocker",
  ]
end

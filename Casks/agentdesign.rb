cask "agentdesign" do
  version "1.2.2"
  sha256 "e20253581f9776fc5247d16209d95c565fa274ff7f6366ba733bb8379d7735b2"

  url "https://getagentdesign.com/api/download/#{version}/AgentDesign-#{version}.dmg"
  name "AgentDesign"
  desc "Local design workspace where AI agents draw and review your app's screens"
  homepage "https://getagentdesign.com/"

  livecheck do
    url "https://downloads.getagentdesign.com/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "AgentDesign.app"

  zap trash: [
    "~/Library/Application Support/AgentDesign",
    "~/Library/Caches/com.getagentdesign.mac",
    "~/Library/Preferences/com.getagentdesign.mac.plist",
  ]
end

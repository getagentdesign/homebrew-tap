cask "agentdesign" do
  version "3.0.0"
  sha256 "9466fb45207fc15c95a8cb0fe380ae4262672fc364f12b97f3f156857032c1f2"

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
  depends_on macos: ">= :sequoia"

  app "AgentDesign.app"

  zap trash: [
    "~/Library/Application Support/AgentDesign",
    "~/Library/Caches/com.getagentdesign.mac",
    "~/Library/Preferences/com.getagentdesign.mac.plist",
  ]
end

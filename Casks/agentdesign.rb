cask "agentdesign" do
  version "3.0.1"
  sha256 "3e23dfe7a7966c5e491e29525769f67bbe5ee4212636a98b10663f69079e40a5"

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

cask "agentdesign" do
  version "2.0.0"
  sha256 "18e00e7954761d507fb75813e07d9344b9544647742229ccba98c5eb0dc71b66"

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

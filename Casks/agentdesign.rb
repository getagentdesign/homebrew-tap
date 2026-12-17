cask "agentdesign" do
  version "2.0.1"
  sha256 "f4128e1d21bdc23d831c68978f8c25a03f613cd9895029f9640628bd73138d91"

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

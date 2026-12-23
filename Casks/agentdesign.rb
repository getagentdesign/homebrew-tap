cask "agentdesign" do
  on_macos do
    version "3.1.2"
    sha256 "28355d1f1f973055fbcb4ad2e801efd8dcd70283d9ad625433c0afdfa9dcc7f2"

    url "https://getagentdesign.com/api/download/#{version}/AgentDesign-#{version}.dmg"

    livecheck do
      url "https://downloads.getagentdesign.com/latest.json"
      strategy :json do |json|
        json["version"]
      end
    end

    depends_on arch: :arm64
    depends_on macos: ">= :sequoia"

    app "AgentDesign.app"

    zap trash: [
      "~/Library/Application Support/AgentDesign",
      "~/Library/Caches/com.getagentdesign.mac",
      "~/Library/Preferences/com.getagentdesign.mac.plist",
    ]
  end
  on_linux do
    version "3.1.2"
    sha256 "5032266e2433a458a75e719039e02285d3d335d5c0e5cedb9bbf0de6c83a9c00"

    url "https://getagentdesign.com/api/download/#{version}/agentdesign_#{version}_amd64.deb"

    livecheck do
      skip "The app updates itself"
    end

    depends_on arch: :x86_64

    container type: :naked

    # The app is a system package (Ubuntu 22.04, Debian 12 or newer): apt adds the libraries it needs.
    installer script: {
      executable: "/usr/bin/apt-get",
      args:       ["install", "--yes", "#{staged_path}/agentdesign_#{version}_amd64.deb"],
      sudo:       true,
    }

    uninstall script: {
      executable: "/usr/bin/apt-get",
      args:       ["remove", "--yes", "agentdesign"],
      sudo:       true,
    }

    zap trash: [
      "~/.cache/com.getagentdesign.linux",
      "~/.local/share/AgentDesign",
      "~/.local/share/com.getagentdesign.linux",
    ]
  end

  name "AgentDesign"
  desc "Local design workspace where AI agents draw and review your app's screens"
  homepage "https://getagentdesign.com/"

  auto_updates true
end

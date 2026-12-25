cask "agentdesign" do
  on_macos do
    version "3.2.0"
    sha256 "74b1de210ba9f7450e8baaebc1e2cffddf5d29ead5c78f284872cf7f41d24515"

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
    version "3.2.0"
    sha256 "3fdcf8599f168873a502f99d32b6517a72016c401ac9e2669257e4e4c0035b65"

    url "https://getagentdesign.com/api/download/#{version}/agentdesign_#{version}_amd64.deb"

    livecheck do
      skip "The app updates itself"
    end

    depends_on arch: :x86_64

    container type: :naked

    # The app is a system package (Ubuntu 24.04 or later; agents need Linux kernel 6.2 or later): apt adds the libraries it needs.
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

cask "shiori" do
  version "1.27.4"
  sha256 "50e7174c3dd2b06af00f646a96ec3e4f0470e3d4fd2a81c8de2c0575758f4872"

  url "https://github.com/Astrolithia/Aidoku/releases/download/shiori-v#{version}/Shiori-#{version}-macOS.dmg"
  name "Shiori"
  desc "Comic and novel reader for macOS based on Aidoku"
  homepage "https://github.com/Astrolithia/Aidoku"

  livecheck do
    url :url
    regex(/^shiori-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64

  app "Shiori.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/Shiori.app"],
                   must_succeed: false
    system_command "/usr/bin/touch",
                   args:         ["#{appdir}/Shiori.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Containers/com.astrolithia.AidokuMac",
  ]
end

cask "shiori" do
  version "2.8.0"
  sha256 "6fc1cda0a89da0497b02f2955cf4306b8ad664a57f89d0124ee8cfabf5d86139"

  url "https://github.com/Astrolithia/Shiori/releases/download/shiori-v#{version}/Shiori-#{version}-macOS.dmg"
  name "Shiori"
  desc "Comic and novel reader for macOS"
  homepage "https://github.com/Astrolithia/Shiori"

  livecheck do
    url :url
    regex(/^shiori-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Shiori.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Shiori.app"],
        must_succeed: false
    run "/usr/bin/touch",
        args:         ["{{appdir}}/Shiori.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Containers/com.astrolithia.ShioriMac",
  ]
end

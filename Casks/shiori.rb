cask "shiori" do
  version "1.30.1"
  sha256 "0388d740e6eae2e111275ec6f55e02ead5b6c25bbc5a2cfdcc1cd818d5aa5943"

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
    "~/Library/Containers/com.astrolithia.AidokuMac",
  ]
end
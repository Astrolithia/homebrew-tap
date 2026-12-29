cask "shiori" do
  version "1.31.0"
  sha256 "85f9fa37caffbc4e6f706ca85e93ba375d16ee7c182d5e9ab9c3a286b58171e9"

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
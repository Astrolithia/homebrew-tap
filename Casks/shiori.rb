cask "shiori" do
  version "2.1.3"
  sha256 "c57d345a235bda35699ae56121c1e149495a2ec12c0134a795cb9023e22d9b93"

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

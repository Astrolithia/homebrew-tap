cask "shiori" do
  version "1.28.1"
  sha256 "ce7e376d615c09a76445abb3fbfa79e9b95373d37f07513d2358ceeb67d6a2fe"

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

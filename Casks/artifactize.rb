cask "artifactize" do
  version "0.37.0"
  sha256 "4d1ae6efec5500c39381e9437bf1bd598c31c3f7a5c18fe3884745eabbb00b36"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.37.0/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

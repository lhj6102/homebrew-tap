cask "artifactize" do
  version "0.24.0"
  sha256 "4f799904952c9c00c1078e1d8f65bce9e0a2409ea872b2027282b6abb3a5ecef"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.24.0/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

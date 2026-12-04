cask "artifactize" do
  version "0.32.0"
  sha256 "6a41e304d2573deac346e192e97a86a0990d076b23801ce9b21479991fd72789"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.32.0/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

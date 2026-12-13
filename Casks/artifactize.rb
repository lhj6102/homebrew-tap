cask "artifactize" do
  version "0.36.2"
  sha256 "b0ad453028e24667dd8b859c22a3848e1e8d4207db1b02aa37eb87af8470d877"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.36.2/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

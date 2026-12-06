cask "artifactize" do
  version "0.33.1"
  sha256 "f784734dc5bc04aba4292d6e46b8bb2de968ce765b4db25fd734b91751a7f58e"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.33.1/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

cask "artifactize" do
  version "0.27.0"
  sha256 "820aa637dd7db8febdcf0dadae9ccdff30c41e90a91db258fecc02c55b2d0435"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.27.0/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

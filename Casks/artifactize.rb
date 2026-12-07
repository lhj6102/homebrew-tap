cask "artifactize" do
  version "0.34.0"
  sha256 "5aff9dec3a940c88f5de1764d5f95487e1d7337bbd1e2097c5de400bc72d98f1"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.34.0/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

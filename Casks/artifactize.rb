cask "artifactize" do
  version "0.34.1"
  sha256 "6c245da0f9545e99051db514012d8e5d157ade31b8f2dc219f4bacd2db3f9c9a"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.34.1/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

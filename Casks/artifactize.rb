cask "artifactize" do
  version "0.27.1"
  sha256 "1b2f44cac421f011060158742db73d7956ae8dc9a9d86a2d59e8f72769014fe9"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.27.1/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

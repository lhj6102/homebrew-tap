cask "artifactize" do
  version "0.37.1"
  sha256 "5e6f75920ef3859a7ee8b8f918d7b0953c62e0e7fcd5d6e7978979e7096db582"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.37.1/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

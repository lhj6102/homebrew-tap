cask "artifactize" do
  version "0.25.1"
  sha256 "d95092b2c8795f2e8e81cd6d70806e6980cb62b5719316cb78d9c1a5d8895b18"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.25.1/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

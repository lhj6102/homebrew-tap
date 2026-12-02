cask "artifactize" do
  version "0.28.0"
  sha256 "87058eacc6db5dd31d03efa7dcbae8af236f570c4928a665a71a111169b0f887"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.28.0/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

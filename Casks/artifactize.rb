cask "artifactize" do
  version "0.38.1"
  sha256 "c1f6f0acd0f67d303b90bb518f435ffbcfd3a746d8ee643c84ed1aea8f983f90"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.38.1/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

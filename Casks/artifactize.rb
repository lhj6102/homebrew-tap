cask "artifactize" do
  version "0.36.1"
  sha256 "15f77b4fc78f0008c681ac907492809cb300a9bc0d1b0c2cb09781f8e37f99af"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.36.1/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

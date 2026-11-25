cask "artifactize" do
  version "0.25.2"
  sha256 "0639f34df78f4ddf6a106449d078a756f90048e0790ee982404ccf2c3ab279c2"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.25.2/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

cask "artifactize" do
  version "0.25.0"
  sha256 "31f33821891bef7f51a13308c1d815ad7792d899554f7eba9108aa3c8f2d8d00"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.25.0/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

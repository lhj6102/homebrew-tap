cask "artifactize" do
  version "0.36.0"
  sha256 "d513b4aa3ef1990e7d34311ad6701e1590d0cfa96053600d8f9dbb2be3cf45b8"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.36.0/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

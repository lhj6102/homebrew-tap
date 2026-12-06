cask "artifactize" do
  version "0.33.0"
  sha256 "407b60b07d83b85ff1432f182a6ab6b60591531d065486c2e808b887e0bfed34"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.33.0/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

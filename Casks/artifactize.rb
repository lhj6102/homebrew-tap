cask "artifactize" do
  version "0.26.0"
  sha256 "69879e2972288c83e690660906b9f83c48781b6924b1f4fec7e437811141ae51"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.26.0/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

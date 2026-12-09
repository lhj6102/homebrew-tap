cask "artifactize" do
  version "0.35.0"
  sha256 "12d0ee7a7d954e633f4db100011c75f6f1ff891e50f2ae845e8dedd6340ce392"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.35.0/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

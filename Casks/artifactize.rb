cask "artifactize" do
  version "0.37.2"
  sha256 "ba02de8533e6a37ed776fc96b391383a36bda10591115498df087849f0d7804c"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.37.2/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

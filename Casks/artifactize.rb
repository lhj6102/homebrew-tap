cask "artifactize" do
  version "0.29.0"
  sha256 "7d1b5b426621ef73f996c9731e03e6e28ff69580a14f81e867ef0d0cd92baf26"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.29.0/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

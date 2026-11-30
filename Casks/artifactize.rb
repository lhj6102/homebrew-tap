cask "artifactize" do
  version "0.27.2"
  sha256 "8569ab2bbebb35717bb533a5be3f17764ae39f5f402895673e3afd2ce583ec15"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.27.2/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

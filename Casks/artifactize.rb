cask "artifactize" do
  version "0.31.0"
  sha256 "fd4e21ad0e8288d7e47a0a4f49e358e72073fd140a059edc93982f81a7a3aac3"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.31.0/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

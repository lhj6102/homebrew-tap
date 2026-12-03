cask "artifactize" do
  version "0.30.0"
  sha256 "eee1ab08c62340f93e92ab928b953a11108057e130ffd654347acdd804d53c67"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.30.0/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

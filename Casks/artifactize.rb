cask "artifactize" do
  version "0.23.0"
  sha256 "0cc32c9faa502da80485b93bd7a85e746c19e9edb1bfa3de26886ff33b7d8d51"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.23.0/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

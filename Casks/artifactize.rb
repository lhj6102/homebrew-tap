cask "artifactize" do
  version "0.38.0"
  sha256 "0d42aeeebc07cd0ec34553905bb6f76b62eef2738597e94e3b3d2cf8dd702cfc"

  url "https://github.com/lhj6102/artifactize/releases/download/v0.38.0/artifactize-desktop-v#{version}-universal-apple-darwin.dmg"
  name "Artifactize"
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev/"

  depends_on :macos

  app "Artifactize.app"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize"
  binary "#{appdir}/Artifactize.app/Contents/MacOS/artifactize-tools"
end

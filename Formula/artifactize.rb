class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.36.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.36.1/artifactize-v0.36.1-aarch64-apple-darwin.tar.gz"
      sha256 "7d63c4a291c362a87bd0839c3fcff8b113ac73302f5306846b053ddb48901908"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.36.1/artifactize-v0.36.1-x86_64-apple-darwin.tar.gz"
      sha256 "29f95d7d51ee07a43269f17352939a4a8f7bb5533ecee61dd22400db8cfb91ca"
    end
  end

  def install
    bin.install "artifactize", "artifactize-tools"
  end

  test do
    assert_equal "artifactize #{version}", shell_output("#{bin}/artifactize --version").strip
    assert_equal "artifactize-tools #{version}", shell_output("#{bin}/artifactize-tools --version").strip
    (testpath/"sample.txt").write("artifactize packaging test\n")
    assert_match "artifactize packaging test", shell_output("#{bin}/artifactize-tools read sample.txt")
  end
end

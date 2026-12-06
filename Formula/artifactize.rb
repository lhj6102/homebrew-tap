class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.33.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.33.0/artifactize-v0.33.0-aarch64-apple-darwin.tar.gz"
      sha256 "d3dde2a03be903c4d34aea682a2c21e0ada49a43f82ac0dbd8e58c7d0bd3d691"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.33.0/artifactize-v0.33.0-x86_64-apple-darwin.tar.gz"
      sha256 "c80cc18fd506917b1d1c653af23dbe81d8d7d6237bfdfaea8ef7a9d07fde96fe"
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

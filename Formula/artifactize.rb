class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.26.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.26.0/artifactize-v0.26.0-aarch64-apple-darwin.tar.gz"
      sha256 "12540928f45eea763621cbdd7d24758e696264371b566e5418ebebcf00172995"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.26.0/artifactize-v0.26.0-x86_64-apple-darwin.tar.gz"
      sha256 "5a5f4aa39f63509b6e045e43fcab5f0e9b89712f9c210d394f32bfdbe7b62f99"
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

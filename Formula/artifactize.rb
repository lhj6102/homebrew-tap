class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.36.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.36.2/artifactize-v0.36.2-aarch64-apple-darwin.tar.gz"
      sha256 "7b11eecd1412e15bdfea61637c204b6545f7173b72728e18caa169fbfc08f7fe"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.36.2/artifactize-v0.36.2-x86_64-apple-darwin.tar.gz"
      sha256 "c803a93a4b7c7df8d8d659d44531c8c7995a12554bc30353742cfc8140c59fa0"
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

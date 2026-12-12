class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.36.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.36.0/artifactize-v0.36.0-aarch64-apple-darwin.tar.gz"
      sha256 "29bce1a6e9cd9975616d18570b56b1b8d6cafcc6168f911853743a95b2ec4ab9"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.36.0/artifactize-v0.36.0-x86_64-apple-darwin.tar.gz"
      sha256 "c5d2404f3db72b91b5c0c69498636eb9dc6bd98e267357dc83be2aa2f0a60108"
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

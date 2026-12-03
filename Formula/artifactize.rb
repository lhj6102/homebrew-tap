class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.30.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.30.0/artifactize-v0.30.0-aarch64-apple-darwin.tar.gz"
      sha256 "12e93124f44ffdd532a8d3a5fa6d88aea0fe5b956e9f5094525a562d3b685ad9"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.30.0/artifactize-v0.30.0-x86_64-apple-darwin.tar.gz"
      sha256 "d5087d1eab2f29c56d03d8e702a234e1476ba9b8381e4d98624e40c8b819af87"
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

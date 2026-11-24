class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.25.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.25.1/artifactize-v0.25.1-aarch64-apple-darwin.tar.gz"
      sha256 "1e7e1ab233a47faf54f83b2c944bb6c589f678bb04c3d57690b8dc01be076079"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.25.1/artifactize-v0.25.1-x86_64-apple-darwin.tar.gz"
      sha256 "b7ddcd8b3a657c917638ad2dea71184419e2588c6ff9ef6fc101eed9bd3039a7"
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

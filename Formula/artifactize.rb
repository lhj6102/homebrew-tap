class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.25.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.25.2/artifactize-v0.25.2-aarch64-apple-darwin.tar.gz"
      sha256 "0336162b7a20f68b5d15be33351e50f875ac60f3afe6f06f68dfc08a660452af"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.25.2/artifactize-v0.25.2-x86_64-apple-darwin.tar.gz"
      sha256 "b125d0b21f77a6bb2d2aca97b597b8f537bd24f8ba52793f8e7676fbad76a804"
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

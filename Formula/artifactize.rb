class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.25.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.25.0/artifactize-v0.25.0-aarch64-apple-darwin.tar.gz"
      sha256 "fd2500ab85efc28066e7467b058af61dfc5e44c6a1d55d5cb401ddb64fef2b46"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.25.0/artifactize-v0.25.0-x86_64-apple-darwin.tar.gz"
      sha256 "6d0e109ea5e16a68eba8448cdfb3b62b6c95d91da43e56d94a825473023501e2"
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

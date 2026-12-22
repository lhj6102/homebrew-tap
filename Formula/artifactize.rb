class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.38.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.38.1/artifactize-v0.38.1-aarch64-apple-darwin.tar.gz"
      sha256 "9a8cd92387ea7228c71597bc81248be1d88cc5ba7cc6386b68316a7d8c84b95b"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.38.1/artifactize-v0.38.1-x86_64-apple-darwin.tar.gz"
      sha256 "2e0c91142f35cd6e5e278d0e7ea61ae76abd390247727cf32a37a02476d5ae1e"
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

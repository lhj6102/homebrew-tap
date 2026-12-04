class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.31.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.31.0/artifactize-v0.31.0-aarch64-apple-darwin.tar.gz"
      sha256 "420f1c278351bba297419aa27fd43afd9c8ef52e43730ad82982833a2d4432ec"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.31.0/artifactize-v0.31.0-x86_64-apple-darwin.tar.gz"
      sha256 "468c01e8ed61e7bfdbc17f86a360c8badd54bb2e39a7f91079d24f179d7a07f4"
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

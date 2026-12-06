class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.33.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.33.1/artifactize-v0.33.1-aarch64-apple-darwin.tar.gz"
      sha256 "90a4b2edcb032778b1beaf2957101caf67b68a71855aad445c2b666aaa7a03e4"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.33.1/artifactize-v0.33.1-x86_64-apple-darwin.tar.gz"
      sha256 "81699d678efe784c317a28575a04515f82d933d5514a3a7375f1698973620ef8"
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

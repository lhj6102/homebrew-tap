class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.29.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.29.0/artifactize-v0.29.0-aarch64-apple-darwin.tar.gz"
      sha256 "b35b10a51c21da8e62f89c8531f196ec01aa05f600176a911956b98748af7b0c"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.29.0/artifactize-v0.29.0-x86_64-apple-darwin.tar.gz"
      sha256 "89302dea64a44e20a793b54822d23cee7c113553f08246e9557861b93d479df4"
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

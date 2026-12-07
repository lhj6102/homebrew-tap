class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.34.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.34.0/artifactize-v0.34.0-aarch64-apple-darwin.tar.gz"
      sha256 "75d8a774a3353f4bc7d0f054d465d06fce29dc0eba49d373050711aaf389ff75"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.34.0/artifactize-v0.34.0-x86_64-apple-darwin.tar.gz"
      sha256 "1bc3063d5033d7c03d145076a9a6fae785ec0c0fac7348faa36e01558b4eeb01"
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

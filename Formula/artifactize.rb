class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.24.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.24.0/artifactize-v0.24.0-aarch64-apple-darwin.tar.gz"
      sha256 "e3e83f131bcda808e1c40b4a4f1d5640412dfbefd6cfc1ec31d98b519e6621cf"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.24.0/artifactize-v0.24.0-x86_64-apple-darwin.tar.gz"
      sha256 "12d7d8aba94abddcd83cb37ddd7351fc9412dfd801fc8b2fedbeb13a5b2891d8"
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

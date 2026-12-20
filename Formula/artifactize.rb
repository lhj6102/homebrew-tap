class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.37.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.37.2/artifactize-v0.37.2-aarch64-apple-darwin.tar.gz"
      sha256 "31311d0bc6240b5d307a6fb17fbdda6db53fab1bb214c649d3887127ff6386cf"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.37.2/artifactize-v0.37.2-x86_64-apple-darwin.tar.gz"
      sha256 "05f541c342ba5f20950e596da0043f94422e685f747347a188e2dc6e289c972b"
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

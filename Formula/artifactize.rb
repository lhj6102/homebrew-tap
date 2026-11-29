class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.27.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.27.0/artifactize-v0.27.0-aarch64-apple-darwin.tar.gz"
      sha256 "754a3bbade5338c3b00d297cc6bc54d6ac7e484f8a9ee75cbdbecd8a385f1f26"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.27.0/artifactize-v0.27.0-x86_64-apple-darwin.tar.gz"
      sha256 "0029a3a185960b2346d693c47e7c8f7faf6909bd02555425c4d4f68b8d90dd64"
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

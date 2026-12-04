class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.32.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.32.0/artifactize-v0.32.0-aarch64-apple-darwin.tar.gz"
      sha256 "f9cd5dcfa321d081eba9e2a6092316f478ec8b959b020c98617eeda9faab7bc3"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.32.0/artifactize-v0.32.0-x86_64-apple-darwin.tar.gz"
      sha256 "65a280e9f3a06074180c918fbe4ff8ee264dd9e0edc6fb8feeca069eb4a345b0"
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

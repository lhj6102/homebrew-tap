class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.37.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.37.1/artifactize-v0.37.1-aarch64-apple-darwin.tar.gz"
      sha256 "194d189fb54e4b38355350b45c59fa71f1fdb12f1bbb3f624f78044d02642b2e"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.37.1/artifactize-v0.37.1-x86_64-apple-darwin.tar.gz"
      sha256 "7dd9b51ddcf5998e2be20533cd643df857515736ad4ffe620f053b99b8c51988"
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

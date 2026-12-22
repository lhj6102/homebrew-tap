class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.38.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.38.0/artifactize-v0.38.0-aarch64-apple-darwin.tar.gz"
      sha256 "804c69ac8898f70d55d215064d44706b28eac36174393348f2b73319d8c99faa"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.38.0/artifactize-v0.38.0-x86_64-apple-darwin.tar.gz"
      sha256 "67288ce933eb1e87c263bd300ab3c91443a75d9a484dacc420b1142a2df3753f"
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

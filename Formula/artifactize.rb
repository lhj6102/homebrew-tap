class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.23.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.23.0/artifactize-v0.23.0-aarch64-apple-darwin.tar.gz"
      sha256 "94549e546cd3080f99f01175adaafdc7a962a9a92d6604896d58ca5e36a126af"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.23.0/artifactize-v0.23.0-x86_64-apple-darwin.tar.gz"
      sha256 "57efec3ef46e1677e3e0983b0a8adaf9f9f142551c9914923e9020423fed1091"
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

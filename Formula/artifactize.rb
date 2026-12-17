class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.37.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.37.0/artifactize-v0.37.0-aarch64-apple-darwin.tar.gz"
      sha256 "76fda6a5c99aa758fe9d84fbf7100b2109a202de66da79635e6cfac10b2abb5e"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.37.0/artifactize-v0.37.0-x86_64-apple-darwin.tar.gz"
      sha256 "8874a641b2efb1db3e7f3bdd5298fcb2be9b4d89f3dbbb23b40625cc335c6ec7"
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

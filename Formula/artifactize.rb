class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.27.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.27.2/artifactize-v0.27.2-aarch64-apple-darwin.tar.gz"
      sha256 "c3366009d4a707d28b00f860f609292b5600f8270139e53b17fd2dec11e93b93"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.27.2/artifactize-v0.27.2-x86_64-apple-darwin.tar.gz"
      sha256 "e70f7f2163859e6294c03e7b79f3d3a2928c8e45396c8c9f7a17a5e050c038db"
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

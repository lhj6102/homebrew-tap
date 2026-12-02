class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.28.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.28.0/artifactize-v0.28.0-aarch64-apple-darwin.tar.gz"
      sha256 "9a7aeec0142e33f9c06714e180c8a0db76795348c6cec94f722e9369fb439d12"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.28.0/artifactize-v0.28.0-x86_64-apple-darwin.tar.gz"
      sha256 "0d84fa1674f4c3111a2ab5806d55842fdca626eee62d8b1c2becf5acb36127e4"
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

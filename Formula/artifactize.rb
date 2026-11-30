class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.27.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.27.1/artifactize-v0.27.1-aarch64-apple-darwin.tar.gz"
      sha256 "800ade4b043472157173596ed8f3b8e1dcbec60552d3c8e716395d502728d57e"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.27.1/artifactize-v0.27.1-x86_64-apple-darwin.tar.gz"
      sha256 "cb3f768c6ed172212eaa6d237a95e7dbc2223946c9e374eb60cda5a8315f635e"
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

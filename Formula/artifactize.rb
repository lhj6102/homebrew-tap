class Artifactize < Formula
  desc "Declare and verify artifacts with reusable evidence"
  homepage "https://artifactize.dev"
  version "0.35.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.35.0/artifactize-v0.35.0-aarch64-apple-darwin.tar.gz"
      sha256 "df6fceedc141a22b257d9d0118794bc4fd894c2d1a87ba25ca7b081b5ce0a19a"
    end
    on_intel do
      url "https://github.com/lhj6102/artifactize/releases/download/v0.35.0/artifactize-v0.35.0-x86_64-apple-darwin.tar.gz"
      sha256 "be87cd9cae049137556848d99b243286eac7f7fe4771a2cae5675260a5876171"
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

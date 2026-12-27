class Consuela < Formula
  desc "Reclaim disk space from Xcode leftovers, developer caches, and Docker"
  homepage "https://github.com/exddc/consuela"
  url "https://github.com/exddc/consuela/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "3d0f752c80d17e9d1e0c9f796085370fcf3c731e479833eaed610a20164a03b5"
  license "MIT"

  depends_on :macos

  def install
    inreplace "consuela", /^INSTALL_METHOD=script$/, "INSTALL_METHOD=brew"
    bin.install "consuela"
  end

  test do
    assert_equal "consuela #{version}", shell_output("#{bin}/consuela --version").strip
    system bin/"consuela", "--dry-run", "--cache"
    assert_match "brew upgrade consuela", shell_output("#{bin}/consuela --update")
  end
end

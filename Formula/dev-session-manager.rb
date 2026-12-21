class DevSessionManager < Formula
  desc "Quick development session bootstrapping with tmux"
  homepage "https://github.com/jeryldev/dev-session-manager"
  url "https://github.com/jeryldev/dev-session-manager/archive/refs/tags/v3.15.0.tar.gz"
  sha256 "79c95a2e570b4809a9b661f02d75a5c43a66d6cb0ac68cb969ecc8366f370ad9"
  license "MIT"

  depends_on "tmux"

  def install
    bin.install "dev.zsh" => "dev"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/dev version")
    help = shell_output("#{bin}/dev help")
    assert_match "Dev session manager", help
    assert_match "dev factory onboard", help
    assert_match "dev factory report --check", help
    assert_match "dev factory account", help
  end
end

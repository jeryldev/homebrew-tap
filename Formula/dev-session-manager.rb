class DevSessionManager < Formula
  desc "Quick development session bootstrapping with tmux"
  homepage "https://github.com/jeryldev/dev-session-manager"
  url "https://github.com/jeryldev/dev-session-manager/archive/refs/tags/v3.16.0.tar.gz"
  sha256 "b8bedb4aee0e9d32988d7c5f0954b3f3ace66c140bd0a490671ea67ef23819fe"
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
    assert_match "dev factory lanes", help
    assert_match "dev factory follow", help
    assert_match "dev factory retro --merges", help
  end
end

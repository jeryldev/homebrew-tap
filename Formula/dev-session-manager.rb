class DevSessionManager < Formula
  desc "Quick development session bootstrapping with tmux"
  homepage "https://github.com/jeryldev/dev-session-manager"
  url "https://github.com/jeryldev/dev-session-manager/archive/refs/tags/v3.17.0.tar.gz"
  sha256 "6a45fcc2db671ac9167a8c5705e28ce52b8a5f7c635b1dd66786c046746871b5"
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
    assert_match "dev factory reuse", help
    assert_match "dev factory follow", help
    assert_match "dev factory retro --merges", help
  end
end

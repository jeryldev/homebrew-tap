class DevSessionManager < Formula
  desc "Quick development session bootstrapping with tmux"
  homepage "https://github.com/jeryldev/dev-session-manager"
  url "https://github.com/jeryldev/dev-session-manager/archive/refs/tags/v3.18.0.tar.gz"
  sha256 "216de1249cdecd1572b28af91c90e38f65b718b235d8de391d142604a7b67e44"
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
    reuse = shell_output("#{bin}/dev factory reuse --help")
    %w[--reset --stack --resume --park].each do |flag|
      assert_match flag, reuse
    end
    assert_match "dev factory follow", help
    assert_match "dev factory retro --merges", help
  end
end

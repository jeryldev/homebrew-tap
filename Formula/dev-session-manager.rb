class DevSessionManager < Formula
  desc "Quick development session bootstrapping with tmux"
  homepage "https://github.com/jeryldev/dev-session-manager"
  url "https://github.com/jeryldev/dev-session-manager/archive/refs/tags/v3.13.0.tar.gz"
  sha256 "6826c1c6d06eab95c06843887c1d09c94ca1d736ed467fdde4b1b000015125ee"
  license "MIT"

  depends_on "tmux"

  def install
    bin.install "dev.zsh" => "dev"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/dev version")
    assert_match "Dev session manager", shell_output("#{bin}/dev help")
  end
end

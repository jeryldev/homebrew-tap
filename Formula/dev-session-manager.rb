class DevSessionManager < Formula
  desc "Quick development session bootstrapping with tmux"
  homepage "https://github.com/jeryldev/dev-session-manager"
  url "https://github.com/jeryldev/dev-session-manager/archive/refs/tags/v3.12.0.tar.gz"
  sha256 "14f63d46d81aa98d9b290657565055b4a4da8e68fb2c846fb1340d03edb6ed5d"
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

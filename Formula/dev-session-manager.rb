class DevSessionManager < Formula
  desc "Quick development session bootstrapping with tmux"
  homepage "https://github.com/jeryldev/dev-session-manager"
  url "https://github.com/jeryldev/dev-session-manager/archive/refs/tags/v3.19.0.tar.gz"
  sha256 "3004d35c68ebe235f6459d6d2b5fd59c488a5e8875b80162189a143e5b53a226"
  license "MIT"

  depends_on "tmux"

  def install
    bin.install "dev.zsh" => "dev"
    libexec.install "contrib/allocator-one-handoff.py" => "dsm-allocator-one"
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
    assert_match "dev factory managed", help
    managed = shell_output("#{bin}/dev factory managed --help")
    %w[--approve --once --watch --disable].each do |flag|
      assert_match flag, managed
    end
    assert_match "--prepare", shell_output("#{libexec}/dsm-allocator-one --help")
    assert_match "dev factory follow", help
    assert_match "dev factory retro --merges", help
  end
end

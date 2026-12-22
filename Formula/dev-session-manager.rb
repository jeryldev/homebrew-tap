class DevSessionManager < Formula
  desc "Quick development session bootstrapping with tmux"
  homepage "https://github.com/jeryldev/dev-session-manager"
  url "https://github.com/jeryldev/dev-session-manager/archive/refs/tags/v3.20.0.tar.gz"
  sha256 "234d837541d8304ae2b9ec30466d6f6607e47e9c5ef1b9a0213c0c594a439c05"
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
    %w[--observe --ledger --approve --once --watch --disable].each do |flag|
      assert_match flag, managed
    end
    assert_match "--prepare", shell_output("#{libexec}/dsm-allocator-one --help")
    assert_match "dev factory follow", help
    assert_match "dev factory retro --merges", help
  end
end

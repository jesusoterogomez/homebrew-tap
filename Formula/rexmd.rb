class Rexmd < Formula
  desc "Fast Markdown viewer for Rex terminal panes"
  homepage "https://github.com/jesusoterogomez/rexmd"
  url "https://github.com/jesusoterogomez/rexmd/releases/download/v0.1.2/rexmd-0.1.2-macos.tar.gz"
  sha256 "bbcd350447d3102492f2c9823af2b4ba3f153c4ccb74362251d8f95d7ccb4e49"
  license "MIT"

  depends_on macos: :sonoma

  def install
    # The handler app must sit beside the real rexmd, which bin/rexmd links to.
    libexec.install "libexec/rexmd", "libexec/rexmd-handler.app"
    bin.install_symlink libexec/"rexmd"
    prefix.install "THIRD_PARTY_NOTICES.md"
  end

  def caveats
    <<~EOS
      Run `rexmd setup` once from a Rex pane. It makes Cmd-click on a Markdown path open rexmd, and adds
      rexmd's key block (Cmd-A, Cmd-F, zoom keys, silent sidebar swipe) to Rex's init.lua.

      Upgrades refresh that block automatically the first time a viewer opens, unless a release
      changes its keys. Then the viewer's bar asks you to run `rexmd setup` again.
      `rexmd doctor` checks the installation.
    EOS
  end

  test do
    assert_equal "rexmd #{version}", shell_output("#{bin}/rexmd --version").strip
    # The test's home has no setup, so doctor fails, but finds the files installed beside rexmd.
    output = shell_output("#{bin}/rexmd doctor", 1)
    assert_match "ok   rexmd-handler.app beside rexmd at #{libexec}/rexmd-handler.app", output
    assert_match "ok   Mermaid library at #{libexec}/rexmd-handler.app/Contents/Resources/mermaid.min.js", output
  end
end

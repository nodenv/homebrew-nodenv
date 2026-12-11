class NodenvPackageRehash < Formula
  desc "Automatically runs `nodenv rehash`"
  homepage "https://github.com/nodenv/nodenv-package-rehash"
  url "https://github.com/nodenv/nodenv-package-rehash/archive/refs/tags/v1.4.1.tar.gz"
  sha256 "3829eb18c396d33c4a59ee88c0aa26516a8074dc3ec0f183e11ff51a105042fa"
  head "https://github.com/nodenv/nodenv-package-rehash.git", branch: "main"

  deprecate! date: "2026-12-10", because: :repo_archived

  depends_on "nodenv"

  def install
    prefix.install Dir["*"]
  end

  def caveats
    <<~MSG
      Speed up your shell initialization!
      With this plugin now installed, you can (optionally) configure nodenv to skip rehashing on shell startup.
      In your shell startup file (.bash_profile, .bashrc or .zshrc), add `--no-rehash` to the `nodenv init` line.
          eval "$(nodenv init - --no-rehash)"
    MSG
  end

  test do
    assert_match(/^package-hooks$/, shell_output("nodenv commands"))
    assert_match("install-pkg-hooks.bash", shell_output("nodenv hooks install"))
  end
end

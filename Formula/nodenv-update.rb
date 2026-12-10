class NodenvUpdate < Formula
  desc "Update nodenv and installed plugins"
  homepage "https://github.com/nodenv/nodenv-update"
  url "https://github.com/nodenv/nodenv-update/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "ffc6d5691e17961b18d7ade216f60ae70b11ae3835d68a64bb87f55336962f0d"
  head "https://github.com/nodenv/nodenv-update.git", branch: "main"

  depends_on "nodenv"

  def install
    prefix.install Dir["*"]
  end

  test do
    assert_match(/^update$/, shell_output("nodenv commands"))
  end
end

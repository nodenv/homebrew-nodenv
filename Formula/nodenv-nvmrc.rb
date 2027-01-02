class NodenvNvmrc < Formula
  desc "Activate Node version from .nvmrc"
  homepage "https://github.com/nodenv/nodenv-nvmrc"
  url "https://github.com/nodenv/nodenv-nvmrc/archive/refs/tags/v1.0.7.tar.gz"
  sha256 "ab862d0a515e55ed1e8c2c1f565d3c3d728c310e6f4410c14d70df2cafeafa51"
  head "https://github.com/nodenv/nodenv-nvmrc.git", branch: "main"

  depends_on "nodenv"

  def install
    prefix.install Dir["*"]
  end

  test do
    assert_match(/\bnvmrc\b/, shell_output("nodenv hooks which"))
  end
end

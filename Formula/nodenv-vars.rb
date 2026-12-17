class NodenvVars < Formula
  desc "Set global and project-specific environment variables"
  homepage "https://github.com/nodenv/nodenv-vars"
  url "https://github.com/nodenv/nodenv-vars/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "7c9d51b47579247cdb0d2d6cc15d0636f31b4980a0a481b4e9d32e44053f1946"
  head "https://github.com/nodenv/nodenv-vars.git", branch: "main"

  depends_on "nodenv"

  def install
    prefix.install Dir["*"]
  end

  test do
    assert_match(/^vars$/, shell_output("nodenv commands"))
  end
end

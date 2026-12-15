class NodenvPackageJsonEngine < Formula
  desc "Activate Node version from the package.json#engines.node field"
  homepage "https://github.com/nodenv/nodenv-package-json-engine"
  url "https://github.com/nodenv/nodenv-package-json-engine/archive/refs/tags/v4.0.0.tar.gz"
  sha256 "06c3de0c8e49bd9ee4b96a8a8a213acb09b4f84677265886695c8ea8fd4abb52"
  head "https://github.com/nodenv/nodenv-package-json-engine.git", branch: "main"

  depends_on "nodenv"

  def install
    prefix.install Dir["*"]
  end

  test do
    assert_match(/\bpackage-json-engine\b/, shell_output("nodenv hooks version-name"))
  end
end

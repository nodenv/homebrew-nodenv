class NodeBuildUpdateDefs < Formula
  desc "Generate node-build definitions from nodejs.org"
  homepage "https://github.com/nodenv/node-build-update-defs"
  url "https://github.com/nodenv/node-build-update-defs/archive/refs/tags/v3.0.0.tar.gz"
  sha256 "7632b82263cea8a072cb997d4f09e92dbdde86d001f6bc0b00f6359ed2a33c3b"
  head "https://github.com/nodenv/node-build-update-defs.git", branch: "main"

  depends_on "node-build"
  depends_on "nodenv"

  def install
    prefix.install Dir["*"]
  end

  def caveats
    <<~MSG
      For `node-build`/`nodenv install` to pick up definitions written by this plugin,
      ensure directory exists in NODE_BUILD_DEFINITIONS:
          export NODE_BUILD_DEFINITIONS="#{share}/node-build"
    MSG
  end

  test do
    assert_match(/^update-version-defs$/, shell_output("nodenv commands"))
  end
end

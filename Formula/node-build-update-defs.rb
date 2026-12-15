class NodeBuildUpdateDefs < Formula
  desc "Generate node-build definitions from nodejs.org"
  homepage "https://github.com/nodenv/node-build-update-defs"
  url "https://github.com/nodenv/node-build-update-defs/archive/refs/tags/v4.0.0.tar.gz"
  sha256 "c4fe2b9a015443ca63ef19bcf78f8d2c01385ec184ddb58308a78e09583fda7e"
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

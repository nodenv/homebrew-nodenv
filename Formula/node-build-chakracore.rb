class NodeBuildChakracore < Formula
  desc "Provides node-build definitions for Node.js on ChakraCore"
  homepage "https://github.com/nodenv/node-build-chakracore"
  url "https://github.com/nodenv/node-build-chakracore/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "f3d0661d46a09f63f838fe8e0776d7cc5524d8615fba5256cf13ee9484b1a432"
  head "https://github.com/nodenv/node-build-chakracore.git", branch: "main"

  depends_on "node-build"

  def install
    ENV["PREFIX"] = prefix
    system "./install.sh"
  end

  def caveats
    <<~MSG
      For `node-build`/`nodenv install` to pick up definitions provided by this plugin,
      ensure directory exists in NODE_BUILD_DEFINITIONS:
          export NODE_BUILD_DEFINITIONS="#{share}/node-build"
    MSG
  end

  test do
    system "ls", "#{share}/node-build"
  end
end

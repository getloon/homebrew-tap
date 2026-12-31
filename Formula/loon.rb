class Loon < Formula
  desc "Local CLI and MCP server for Loon — expose visual moodboards and taste briefs to AI agents"
  homepage "https://loon.pab.dev/mcp"
  url "https://loon.pab.dev/releases/loon-mcp-1.3.0.tgz"
  sha256 "cbe8d51a1d3687f27d1d2839542ef21cfc9b35be464d6923bbb6148d08409877"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]

    (bin/"loon").write <<~SH
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/loon.mjs" "$@"
    SH

    (bin/"loon-mcp").write <<~SH
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/loon-mcp.mjs" "$@"
    SH

    chmod 0755, bin/"loon"
    chmod 0755, bin/"loon-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loon --version")
  end
end

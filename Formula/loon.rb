class Loon < Formula
  desc "Local CLI and MCP server for Loon — expose visual moodboards and taste briefs to AI agents"
  homepage "https://loon.pab.dev/mcp"
  url "https://loon.pab.dev/releases/loon-mcp-1.2.0.tgz"
  sha256 "9b86e97ab69a5658c0caeb8bb1154f7105eb122c08ce2636d98c6762380bdbb9"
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

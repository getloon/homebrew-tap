class Loon < Formula
  desc "Local CLI and MCP server for Loon — expose visual moodboards and taste briefs to AI agents"
  homepage "https://loon.pab.dev/mcp"
  url "https://loon.pab.dev/releases/loon-mcp-1.1.0.tgz"
  sha256 "252944a516a6d20ca991ca3421f0d13c2a3e20f10674203605a18ddec063619f"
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

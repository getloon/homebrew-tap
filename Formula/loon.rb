class Loon < Formula
  desc "Local CLI and MCP server for Loon — expose visual moodboards and taste briefs to AI agents"
  homepage "https://loon.pab.dev/mcp"
  url "https://media.loon.pab.dev/releases/loon-mcp-1.0.0.tgz"
  sha256 "02db911041328e5adf4200926253260af9ae9247d41ad4cb030a90608022cf4c"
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

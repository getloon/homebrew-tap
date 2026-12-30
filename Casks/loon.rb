cask "loon" do
  version "1.4.0"
  sha256 "555eba6c6bea67220350436899f2c31e449c391e8510c8ec1e53aace706afb4f"

  url "https://loon.pab.dev/releases/Loon-#{version}-macos.zip"
  name "Loon"
  desc "Local-first visual curation workbench for designers and their AI agents"
  homepage "https://loon.pab.dev"

  auto_updates true
  depends_on macos: :sonoma

  app "Loon.app"

  zap trash: [
    "~/Library/Application Support/Loon",
    "~/Library/Preferences/dev.pab.loon.plist",
  ]
end

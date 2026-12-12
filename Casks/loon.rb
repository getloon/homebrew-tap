cask "loon" do
  version "1.1.0"
  sha256 "b7e2baf1b884002cd776964f6146ce9bd486fe5de7830963f5a2f6c90d02bff7"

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

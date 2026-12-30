cask "loon" do
  version "1.5.0"
  sha256 "05ddc140626312c8a45c7cc3ab0807211dd5bad9e4e24bf3e8a09751aa279117"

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

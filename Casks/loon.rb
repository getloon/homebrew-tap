cask "loon" do
  version "1.7.0"
  sha256 "98714b21d9a42d1ece5e424da3b999c18c2b6d148441c49e8d4432dbba834096"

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

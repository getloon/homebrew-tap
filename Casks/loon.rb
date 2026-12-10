cask "loon" do
  version "1.0.0"
  sha256 "1371741bb384457076232c4cb99b4488bf0e84357fbb54094453ab348f521945"

  url "https://media.loon.pab.dev/releases/Loon-#{version}-macos.zip"
  name "Loon"
  desc "Local-first visual curation workbench for designers and their AI agents"
  homepage "https://loon.pab.dev"

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Loon.app"

  zap trash: [
    "~/Library/Application Support/Loon",
    "~/Library/Preferences/dev.pab.loon.plist",
  ]
end

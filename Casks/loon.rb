cask "loon" do
  version "1.9.0"
  sha256 "aa0eb3a61d788264819f724506ca8ef0dc1aba8f5b613a12d4b1fa2d705362b9"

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

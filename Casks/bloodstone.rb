cask "bloodstone" do
  version "0.5.0"
  sha256 "d24ef13dd47e4cde4d4dccfb0f345cda58abb0307075b4074eb165c24193b60f"

  url "https://github.com/TPAteeq/bloodstone/releases/download/v#{version}/Bloodstone-#{version}-macos-arm64.zip"
  name "Bloodstone"
  desc "Native app for Obsidian vaults, written in Blood"
  homepage "https://github.com/TPAteeq/bloodstone"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Bloodstone.app"

  zap trash: "~/.config/bloodstone"

  caveats <<~EOS
    Bloodstone has no Apple developer signature, so macOS stops it the first time.
    In that warning press Done, not Move to Trash, which removes the app.
    Then open System Settings > Privacy & Security and choose Open Anyway.
  EOS
end

cask "bloodstone" do
  version "0.4.1"
  sha256 "5f9d40b06789b1d28261fa71441782ae2f6a91d4ca2d1f961a727e8592b8037f"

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
    Open System Settings > Privacy & Security and choose Open Anyway.
  EOS
end

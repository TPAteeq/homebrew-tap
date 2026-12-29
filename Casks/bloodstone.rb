cask "bloodstone" do
  version "0.3.0"
  sha256 "03ddb792d6471b3de0cd0c4f5ea47faf14ec5fce08ee2857e892f2f78b39fd18"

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

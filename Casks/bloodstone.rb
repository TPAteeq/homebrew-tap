cask "bloodstone" do
  version "0.4.0"
  sha256 "7e767cc8e83cc0b17a11eca37d305e4becd7f831417257cb83b40ff818062941"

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

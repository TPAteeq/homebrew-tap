cask "bloodstone" do
  version "0.2.0"
  sha256 "0c223dbdbb3020f44246514262f9be1c0d212e15ebbaa5019b7e70766263ce94"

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

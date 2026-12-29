cask "bloodstone" do
  version "0.3.1"
  sha256 "965f4b80ee8ccc82bdeb449ad207db0507fb2d2e53fd2d475db6f83a2ef77522"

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

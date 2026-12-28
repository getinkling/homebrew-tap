cask "inkling-nightly" do
  version "0.2.0"
  sha256 "ca89baec76bafd2d4713252626cd143d2f5512a59a1246d21c67194df7cfa57c"

  url "https://dl.getinkling.dev/v0.2.0/Inkling-0.2.0-macos-aarch64.dmg"
  name "Inkling Nightly"
  desc "Beta / nightly build of Inkling — private, local-first visual library and reader"
  homepage "https://getinkling.dev"

  conflicts_with cask: "inkling"
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Inkling.app"

  zap trash: [
    "~/Library/Application Support/dev.getinkling.desktop",
    "~/Library/Caches/dev.getinkling.desktop",
    "~/Library/Preferences/dev.getinkling.desktop.plist",
    "~/Library/Saved Application State/dev.getinkling.desktop.savedState",
  ]
end

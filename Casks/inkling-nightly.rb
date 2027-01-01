cask "inkling-nightly" do
  version "0.3.1-nightly.20270101.318"
  sha256 "e1a71feed86c7a83bb37b4f6ca38560c7a82b908b344a3cf9dfd921d127b2468"

  url "https://dl.getinkling.dev/v0.3.1-nightly.20270101.318/Inkling-0.3.0-macos-aarch64.dmg"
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

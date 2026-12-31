cask "inkling-nightly" do
  version "0.3.1-nightly.20261231.317"
  sha256 "9f439395727a22f86fad0fe75159bcfea1155383aed23585acf34f0a9d4fffc3"

  url "https://dl.getinkling.dev/v0.3.1-nightly.20261231.317/Inkling-0.3.0-macos-aarch64.dmg"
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

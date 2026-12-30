cask "inkling-nightly" do
  version "0.3.1-nightly.20261230.315"
  sha256 "fa30d61b63ccd938ca355268efcd9f4da4d9d96ebe9d2cf0fc3e97ddc40b644c"

  url "https://dl.getinkling.dev/v0.3.1-nightly.20261230.315/Inkling-0.3.0-macos-aarch64.dmg"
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

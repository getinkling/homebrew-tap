cask "inkling-nightly" do
  version "0.2.1"
  sha256 "17e0a054d072ea28d39aa44ab3f46fdefd4774ecfc24166dfd5054893fedaa77"

  url "https://dl.getinkling.dev/v0.2.1/Inkling-0.2.1-macos-aarch64.dmg"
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

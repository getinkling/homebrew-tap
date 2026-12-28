cask "inkling-nightly" do
  version "0.1.1-nightly"
  sha256 :no_check

  url "https://dl.getinkling.dev/nightly/inkling-macos-aarch64.dmg",
      verified: "dl.getinkling.dev/"
  name "Inkling Nightly"
  desc "Beta / nightly build of Inkling — private, local-first visual library and reader"
  homepage "https://getinkling.dev"

  conflicts_with cask: "inkling"
  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "Inkling.app"

  zap trash: [
    "~/Library/Application Support/dev.getinkling.desktop",
    "~/Library/Caches/dev.getinkling.desktop",
    "~/Library/Preferences/dev.getinkling.desktop.plist",
    "~/Library/Saved Application State/dev.getinkling.desktop.savedState",
  ]
end

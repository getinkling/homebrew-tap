cask "inkling-nightly" do
  version "0.5.0-nightly.20270102.320"
  sha256 "4f611627b25b70985ab166a5388709101dd8b422bc094fc3735688635848e98e"

  url "https://dl.getinkling.dev/v0.5.0-nightly.20270102.320/Inkling-0.5.0-macos-aarch64.dmg"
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

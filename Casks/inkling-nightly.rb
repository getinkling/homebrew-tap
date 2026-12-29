cask "inkling-nightly" do
  version "0.3.0"
  sha256 "3366265fa22381521333ec4741384eb037af21c309252f8a7720814ef33b5032"

  url "https://dl.getinkling.dev/v0.3.0/Inkling-0.3.0-macos-aarch64.dmg"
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

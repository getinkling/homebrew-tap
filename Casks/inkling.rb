cask "inkling" do
  version "0.1.1"
  sha256 :no_check

  url "https://dl.getinkling.dev/v#{version}/Inkling-#{version}-macos-aarch64.dmg",
      verified: "dl.getinkling.dev/"
  name "Inkling"
  desc "Private, local-first visual library and reader"
  homepage "https://getinkling.dev"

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

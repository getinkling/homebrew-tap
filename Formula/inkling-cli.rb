class InklingCli < Formula
  desc "CLI and local library daemon for Inkling"
  homepage "https://getinkling.dev"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.getinkling.dev/v0.4.0/inkling-0.4.0-macos-aarch64.tar.gz"
      sha256 "1d5acb50dc35e3e18408d8f40cac1b6616ff104c4c8ad7182625b2da360cdac5"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.getinkling.dev/v0.4.0/inkling-0.4.0-linux-x86_64.tar.gz"
      sha256 "10145bbe7b417cdd8415032eb0646c61ad650c3167d4e259d4b6eb84cd8528ad"
    end
  end

  def install
    bin.install "inkling-command"
    bin.install "inkling-library"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inkling-command --version")
  end
end

class InklingCli < Formula
  desc "CLI and local library daemon for Inkling"
  homepage "https://getinkling.dev"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.getinkling.dev/v0.2.1/inkling-0.2.1-macos-aarch64.tar.gz"
      sha256 "1c92207473ef85727912fd2b80efddc83f8102283fea2994f138156fd0c8f5cd"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.getinkling.dev/v0.2.1/inkling-0.2.1-linux-x86_64.tar.gz"
      sha256 "50a92df58accd6394fa8d60db0527d52de38e0dee07a232027989f2ba6a1cb2c"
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

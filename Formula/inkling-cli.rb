class InklingCli < Formula
  desc "CLI and local library daemon for Inkling"
  homepage "https://getinkling.dev"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.getinkling.dev/v0.2.0/inkling-0.2.0-macos-aarch64.tar.gz"
      sha256 "85d8b6ecc6766330d446002fa5e982ed69068af56bcd030232bcbb5f6eb1e951"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.getinkling.dev/v0.2.0/inkling-0.2.0-linux-x86_64.tar.gz"
      sha256 "476af55f1b74fca17a81a2d8054b0cb5cb4882a0a811ca1fc29df454d96b4c1a"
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

class InklingCli < Formula
  desc "CLI and local library daemon for Inkling"
  homepage "https://getinkling.dev"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.getinkling.dev/v0.2.0/inkling-0.2.0-macos-aarch64.tar.gz"
      sha256 "bd767976ebcddcf32effcc61043691ba699b1e49f7f7b0db3755adb2a04eebfd"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.getinkling.dev/v0.2.0/inkling-0.2.0-linux-x86_64.tar.gz"
      sha256 "e7d32b2dbfc2863cd5881c22dae42067ea8ef4cf65a29145750cf705a8acc93d"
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

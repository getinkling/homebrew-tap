class InklingCli < Formula
  desc "CLI and local library daemon for Inkling"
  homepage "https://getinkling.dev"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.getinkling.dev/v#{version}/inkling-#{version}-macos-aarch64.tar.gz"
      sha256 :no_check
    end
  end

  on_linux do
    on_intel do
      url "https://dl.getinkling.dev/v#{version}/inkling-#{version}-linux-x86_64.tar.gz"
      sha256 :no_check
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

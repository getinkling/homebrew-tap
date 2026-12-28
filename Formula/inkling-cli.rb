class InklingCli < Formula
  desc "CLI and local library daemon for Inkling"
  homepage "https://getinkling.dev"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.getinkling.dev/v0.2.0/inkling-0.2.0-macos-aarch64.tar.gz"
      sha256 "7fcf30e36c8aae2ede13a74076ae67e874a326a934c5365c7348948cd6ffd069"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.getinkling.dev/v0.2.0/inkling-0.2.0-linux-x86_64.tar.gz"
      sha256 "0818b8bcf1a665dd9989f36e69400ed387b92257b6b2dff28af8bebb8e520057"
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

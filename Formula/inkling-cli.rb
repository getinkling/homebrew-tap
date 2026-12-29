class InklingCli < Formula
  desc "CLI and local library daemon for Inkling"
  homepage "https://getinkling.dev"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.getinkling.dev/v0.3.0/inkling-0.3.0-macos-aarch64.tar.gz"
      sha256 "49101e9000e01e2cf77aa3beb2ba7fa7b8594cb64a5a60fb82b9a9a97f8a796b"
    end
  end

  on_linux do
    on_intel do
      url "https://dl.getinkling.dev/v0.3.0/inkling-0.3.0-linux-x86_64.tar.gz"
      sha256 "388480cd32ef0d45641b2864325b0c97d780a74b2bd65dceadb7dcaf97ffdfe7"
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

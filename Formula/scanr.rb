class Scanr < Formula
  desc "Static analysis and search for TypeScript and JavaScript"
  homepage "https://github.com/nikuscs/scanr"
  version "0.5.4"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/nikuscs/scanr/releases/download/v0.5.4/scanr-macos-arm64.tar.gz"
      sha256 "70f8c98ec809ba099239acd7ead4e083f36869161cb8645ee2037ed3b6d8e959"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nikuscs/scanr/releases/download/v0.5.4/scanr-linux-x64.tar.gz"
      sha256 "e7e33e456138e9ae6bb0277f1b72561584853f8a64718c7396a1841062aa4516"
    end
  end

  def install
    bin.install "scanr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scanr --version")
  end
end

class Scanr < Formula
  desc "Static analysis and search for TypeScript and JavaScript"
  homepage "https://github.com/nikuscs/scanr"
  version "0.5.2"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/nikuscs/scanr/releases/download/v0.5.2/scanr-macos-arm64.tar.gz"
      sha256 "7299da4c7b68893fe914335c27df3351076e03ec17f2729c5e57e6d3011f0d97"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nikuscs/scanr/releases/download/v0.5.2/scanr-linux-x64.tar.gz"
      sha256 "057ccc576b6674cd219d907c06ea1274c4500160f125b31fbf8c228465184fc2"
    end
  end

  def install
    bin.install "scanr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scanr --version")
  end
end

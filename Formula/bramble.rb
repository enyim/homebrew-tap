class Bramble < Formula
  desc "Terminal Git UI"
  homepage "https://github.com/enyim/homebrew-tap"
  version "0.0.4"

  on_macos do
    on_arm do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.4/Bramble-0.0.4-osx-arm64.zip"
      sha256 "0966b054d21196ff86f98ace65de3141a1b31a9f3346b9e49970519c57ec9722"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.4/Bramble-0.0.4-linux-x64.zip"
      sha256 "3268e9537ce0d6461168ba7bfce88a42c95f958ca0b6d6bfb1cb9b35da2413bb"
    end
  end

  def install
    bin.install "Bramble" => "bramble"
  end

  test do
    assert_predicate bin/"bramble", :executable?
  end
end

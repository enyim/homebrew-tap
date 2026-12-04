class Bramble < Formula
  desc "Terminal Git UI"
  homepage "https://github.com/enyim/homebrew-tap"
  version "0.0.6"

  on_macos do
    on_arm do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.6/Bramble-0.0.6-osx-arm64.zip"
      sha256 "fed90b1cdca3c7b5aae58a9a9a237dbf8c16127b01a65e09da6f03a079a99138"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.6/Bramble-0.0.6-linux-x64.zip"
      sha256 "1f5f2e59b02a06cd88a3dceddfaa9e2ebf2f7fc61dfab3a0630fe09ef9f2e132"
    end
  end

  def install
    bin.install "Bramble" => "bramble"
  end

  test do
    assert_predicate bin/"bramble", :executable?
  end
end

class Bramble < Formula
  desc "Terminal Git UI"
  homepage "https://github.com/enyim/homebrew-tap"
  version "0.0.5"

  on_macos do
    on_arm do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.5/Bramble-0.0.5-osx-arm64.zip"
      sha256 "a08b6d07aa66ca36c8c9f8c454334c135f28d03a3aaef8fe64159ea59a1a5da7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.5/Bramble-0.0.5-linux-x64.zip"
      sha256 "55e083d28a732ac61ba448cfc0e126910651b725f7315edfba23d609eddd8967"
    end
  end

  def install
    bin.install "Bramble" => "bramble"
  end

  test do
    assert_predicate bin/"bramble", :executable?
  end
end

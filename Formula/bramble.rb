class Bramble < Formula
  desc "Terminal Git UI"
  homepage "https://github.com/enyim/homebrew-tap"
  version "0.0.20"

  on_macos do
    on_arm do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.20/Bramble-0.0.20-osx-arm64.zip"
      sha256 "9ca695fe5c47ecb60ec67496d83d7c83dc7d9c1a5993afc657f5127876efe108"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.20/Bramble-0.0.20-linux-x64.zip"
      sha256 "d818f94cad7219471d1f48cac712b5bba4efd6a5fdd13208164f9ec42c7aec17"
    end
  end

  def install
    bin.install "Bramble" => "bramble"
  end

  def caveats
    <<~EOS
      Custom UI and syntax themes can be placed in:
        ~/.config/bramble/themes/
        ~/.config/bramble/syntax/
      Bramble initializes these folders with README files on first run.
    EOS
  end

  test do
    assert_predicate bin/"bramble", :executable?
  end
end

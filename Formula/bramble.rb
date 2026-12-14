class Bramble < Formula
  desc "Terminal Git UI"
  homepage "https://github.com/enyim/homebrew-tap"
  version "0.0.16"

  on_macos do
    on_arm do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.16/Bramble-0.0.16-osx-arm64.zip"
      sha256 "b190689ff5a1d0291537f8c335dae3628e513ad72c77062e510c5fec9b4d84e7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.16/Bramble-0.0.16-linux-x64.zip"
      sha256 "5f5ca272ced0d515988cc6206cb38f944e2fe398c3f672e93a00d07aaa07c95c"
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

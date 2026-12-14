class Bramble < Formula
  desc "Terminal Git UI"
  homepage "https://github.com/enyim/homebrew-tap"
  version "0.0.18"

  on_macos do
    on_arm do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.18/Bramble-0.0.18-osx-arm64.zip"
      sha256 "b3d729672dc6827d86c9d8166b87779c638f634758ff8528ba08be1e9614b464"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.18/Bramble-0.0.18-linux-x64.zip"
      sha256 "5fda3006f3607c91d14a53e1d64288da6324e66b8cae64c24af4dc6621815005"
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

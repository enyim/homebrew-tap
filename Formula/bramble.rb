class Bramble < Formula
  desc "Terminal Git UI"
  homepage "https://github.com/enyim/homebrew-tap"
  version "0.0.20"

  on_macos do
    on_arm do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.20/Bramble-0.0.20-osx-arm64.zip"
      sha256 "f642782ceae6b2fb8bbee32415b1bf5e9a256d9c194d1d76c9bcb21eb390b710"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.20/Bramble-0.0.20-linux-x64.zip"
      sha256 "4746ac0b1908004b84f0c9c95599890a34f62a47de1676d3b94320122e870521"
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

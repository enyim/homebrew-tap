class Bramble < Formula
  desc "Terminal Git UI"
  homepage "https://github.com/enyim/homebrew-tap"
  version "0.0.24"

  on_macos do
    on_arm do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.24/Bramble-0.0.24-osx-arm64.zip"
      sha256 "3c49fc6effe1e5f705e1832ded808e6607724cd6c3549aed14c9be64967cd291"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.24/Bramble-0.0.24-linux-x64.zip"
      sha256 "240655f1cec6105c42b46eadf5e73df03255c2f0f4bc738f885620ae6371b212"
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

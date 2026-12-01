class Bramble < Formula
  desc "Terminal Git UI"
  homepage "https://github.com/enyim/homebrew-tap"
  version "0.0.2"

  on_macos do
    on_arm do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.2/Bramble-0.0.2-osx-arm64.zip"
      sha256 "c46ca782f842b1a2969c6049f191bec304fa8a90af68b4f5e280c866312cefff"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.2/Bramble-0.0.2-linux-x64.zip"
      sha256 "ed3269452c00cd1e594571b3ea117c1b46e80585ce738788855aadf5e30b4afd"
    end
  end

  def install
    bin.install "Bramble" => "bramble"
  end

  test do
    assert_predicate bin/"bramble", :executable?
  end
end

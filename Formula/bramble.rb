class Bramble < Formula
  desc "Terminal Git UI"
  homepage "https://github.com/enyim/homebrew-tap"
  version "0.0.8"

  on_macos do
    on_arm do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.8/Bramble-0.0.8-osx-arm64.zip"
      sha256 "aa3ff9fda599cd10abae668d115b2acb64c50666905980205658615f24b55ce8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/enyim/homebrew-tap/releases/download/bramble-0.0.8/Bramble-0.0.8-linux-x64.zip"
      sha256 "48176ceefda72e192f100fd125a703b4469f07008995e628b4b01b255af6b715"
    end
  end

  def install
    bin.install "Bramble" => "bramble"
  end

  test do
    assert_predicate bin/"bramble", :executable?
  end
end

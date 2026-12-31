class Tebure < Formula
  desc "Video stabilization without a camera profile, for AI agents"
  homepage "https://github.com/yusukeshib/tebure"
  version "0.3.1"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.3.1/tebure-aarch64-darwin"
      sha256 "a42cf02e8bb18ba260e522c821c0e32025eff0d3df18942784b788b2191f4c65"
    end
    on_intel do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.3.1/tebure-x86_64-darwin"
      sha256 "af6e24b6ab70d549594ed45f5b91f14c5186f5cfe859f1e478508499cb334529"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.3.1/tebure-aarch64-linux"
      sha256 "a2cc3d0c886a94a2408c7bb1fdd1332900ecaa0e6a086a241eb394f688b6f1c8"
    end
    on_intel do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.3.1/tebure-x86_64-linux"
      sha256 "4f86da870074b2a8ab597ecf334ba2f89b9cdb5af643b3a3ac15fc11aa24cab4"
    end
  end

  def install
    bin.install Dir["tebure-*"].first => "tebure"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tebure --version")
  end
end

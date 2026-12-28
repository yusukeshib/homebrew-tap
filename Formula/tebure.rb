class Tebure < Formula
  desc "Video stabilization without a camera profile, for AI agents"
  homepage "https://github.com/yusukeshib/tebure"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.1.0/tebure-aarch64-darwin"
      sha256 "46f2f3f31a73337217a6e0d0bbbc97b957645d17d7bb145b034a8acf7d25f2de"
    end
    on_intel do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.1.0/tebure-x86_64-darwin"
      sha256 "e42435248cdbbc33c966e75a11babc03c2dee33b69358529f8f95d2b5caf60ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.1.0/tebure-aarch64-linux"
      sha256 "beeef6f22cdb86ea25c4aafa02726ffb1d1f495fe540ac7ebec309a6d129eeb2"
    end
    on_intel do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.1.0/tebure-x86_64-linux"
      sha256 "baf365577075f1be697d92d1d8864231cdeb84996c3adf7f3156f86c5e8e37ee"
    end
  end

  def install
    bin.install Dir["tebure-*"].first => "tebure"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tebure --version")
  end
end

class Tebure < Formula
  desc "Video stabilization without a camera profile, for AI agents"
  homepage "https://github.com/yusukeshib/tebure"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.1.1/tebure-aarch64-darwin"
      sha256 "92cfe44ad3362f089082eaee96109f909d51032dee654dc9681ae29254686e8f"
    end
    on_intel do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.1.1/tebure-x86_64-darwin"
      sha256 "6fa09bd4205cbeafadc72850e9707791cbd68eeab94189ec1db6e2095df97db7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.1.1/tebure-aarch64-linux"
      sha256 "b56c98e2c36bc2d8e38e390ed6d243b349ac3fdec32df5e25678ec59664d3995"
    end
    on_intel do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.1.1/tebure-x86_64-linux"
      sha256 "454d05267104d65414791bbac94af1792d18726ff69a2a461b12ecb031e4bc54"
    end
  end

  def install
    bin.install Dir["tebure-*"].first => "tebure"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tebure --version")
  end
end

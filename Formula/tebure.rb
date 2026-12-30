class Tebure < Formula
  desc "Video stabilization without a camera profile, for AI agents"
  homepage "https://github.com/yusukeshib/tebure"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.2.0/tebure-aarch64-darwin"
      sha256 "237263aa4cc86bc8086ca93d1236ce48270bb6248651a353e0898230f065a415"
    end
    on_intel do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.2.0/tebure-x86_64-darwin"
      sha256 "ecab8d1439115a3c3023d134de9b29d6a078860632cadd2c0c32415ea27cc6c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.2.0/tebure-aarch64-linux"
      sha256 "2e912e9650db39756e851e59305d99ae4eca3ddb6137895461891aa199f65bf4"
    end
    on_intel do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.2.0/tebure-x86_64-linux"
      sha256 "00ca304011797111bbae260446367b98e25dc8ebf6e33b365d5ff1291d8ab1ca"
    end
  end

  def install
    bin.install Dir["tebure-*"].first => "tebure"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tebure --version")
  end
end

class Tebure < Formula
  desc "Video stabilization without a camera profile, for AI agents"
  homepage "https://github.com/yusukeshib/tebure"
  version "0.2.1"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.2.1/tebure-aarch64-darwin"
      sha256 "9977fe5c20f3d3cec3ef67e1a36134ec2105453d83eb4486f01b91a282102d1d"
    end
    on_intel do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.2.1/tebure-x86_64-darwin"
      sha256 "fc4c8b85b49dbc65842e7778f093a2b2a424b6acc1f322cb7319a2dcd2ff920d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.2.1/tebure-aarch64-linux"
      sha256 "f4f88e24f81f926af964cb1a29da4aaa5c73a5340a9358c44ebc6a043d52c093"
    end
    on_intel do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.2.1/tebure-x86_64-linux"
      sha256 "c9cc8007228bb8e19acc3727c85b6d452ac24f20120d839870f60f28c0ad2ead"
    end
  end

  def install
    bin.install Dir["tebure-*"].first => "tebure"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tebure --version")
  end
end

class Tebure < Formula
  desc "Video stabilization without a camera profile, for AI agents"
  homepage "https://github.com/yusukeshib/tebure"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.3.0/tebure-aarch64-darwin"
      sha256 "2240562ed0244d165a3ffe786f57fe6e8f15b660b7e7dc11301a341a5d632458"
    end
    on_intel do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.3.0/tebure-x86_64-darwin"
      sha256 "c5a01b70702d30be6c312ef0895730abfc91deea4c54fda0329e60371b34dc59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.3.0/tebure-aarch64-linux"
      sha256 "531288ee09ac87dc30d7c310c32b38fb3399853de1c967e4e67b219ee671cdd7"
    end
    on_intel do
      url "https://github.com/yusukeshib/tebure/releases/download/v0.3.0/tebure-x86_64-linux"
      sha256 "d444a566e7d7371848bb83753e9e3caa837d8a05e85375c74c228ec45b3b995f"
    end
  end

  def install
    bin.install Dir["tebure-*"].first => "tebure"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tebure --version")
  end
end

class Babysit < Formula
  desc "Wrap shell commands in a PTY for external AI agents"
  homepage "https://github.com/yusukeshib/babysit"
  version "0.24.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yusukeshib/babysit/releases/download/v#{version}/babysit-aarch64-darwin"
      sha256 "7ac126e8f3e919c6b1bfea859a6549b5874fd88c6bf177d9f5c2edc52fe820f6"
    end
    on_intel do
      url "https://github.com/yusukeshib/babysit/releases/download/v#{version}/babysit-x86_64-darwin"
      sha256 "7ca09ea08b81e20b0900f25e3766e20c3dc4b53806313feb7cbfb1c649ea95f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yusukeshib/babysit/releases/download/v#{version}/babysit-aarch64-linux"
      sha256 "c6a9e3069aa5240fedd0ba0dad1ad97b055ffa409d266e380b7fd3a4e8b9720d"
    end
    on_intel do
      url "https://github.com/yusukeshib/babysit/releases/download/v#{version}/babysit-x86_64-linux"
      sha256 "5ecd77e962382aed8121ddad0e72b61d88fa76c06e76dcc3d84d2cf22d5d5b4b"
    end
  end

  def install
    bin.install Dir["babysit-*-#{OS.mac? ? "darwin" : "linux"}"].first => "babysit"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/babysit --help")
  end
end

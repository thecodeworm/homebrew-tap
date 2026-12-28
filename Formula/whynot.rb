# Written by update.sh. Change that file instead.
class Whynot < Formula
  desc "Find out why a command works in your terminal but fails in cron or CI"
  homepage "https://github.com/thecodeworm/whynot"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.7.0/whynot-darwin-arm64"
      sha256 "a52d8863dacec13124ec3ebf6e396bbb7fa776535e58af66147de1adb1be6a5a"
    end
    on_intel do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.7.0/whynot-darwin-amd64"
      sha256 "c8b169be9f1a40154a202daf5a2dc0d4a5db1a83b8a392475f331627e06972f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.7.0/whynot-linux-arm64"
      sha256 "989fe9263b336567ec9eedaba583e11baeb1a7be6dd0940c1c56eb2ae8183e67"
    end
    on_intel do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.7.0/whynot-linux-amd64"
      sha256 "593f74b67356684af4814347d67826fadb57e3124e18efb005083f3f172c6186"
    end
  end

  resource "manual" do
    url "https://github.com/thecodeworm/whynot/releases/download/v0.7.0/whynot.1"
    sha256 "38cab0bbc803bc4b739d0f4a98f16fdfca8e6007d86273a499f8b09458417354"
  end

  def install
    bin.install Dir["whynot-*"].first => "whynot"
    chmod 0755, bin/"whynot"
    generate_completions_from_executable(bin/"whynot", "completion", shells: [:bash, :zsh, :fish])
    resource("manual").stage { man1.install "whynot.1" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whynot version")
    assert_match "It works there too", shell_output("#{bin}/whynot cron --yes -- true")
    assert_path_exists man1/"whynot.1"
  end
end

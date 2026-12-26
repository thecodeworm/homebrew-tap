# Written by update.sh. Change that file instead.
class Whynot < Formula
  desc "Find out why a command works in your terminal but fails in cron or CI"
  homepage "https://github.com/thecodeworm/whynot"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.5.0/whynot-darwin-arm64"
      sha256 "bbf126b92af22bd2c6d290cd029d53c48d7f8d6b9605966b2fd2f7122c7f9424"
    end
    on_intel do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.5.0/whynot-darwin-amd64"
      sha256 "ac8aa95e040d0ccc559937408ba1ed313581ba340a2e1e44d37eb5e17370f43c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.5.0/whynot-linux-arm64"
      sha256 "b3f4d26e8c4a4ef4e915dadedaf71eca9e0d43d52b8c77e1980775b1f8be2041"
    end
    on_intel do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.5.0/whynot-linux-amd64"
      sha256 "32fbbcf26956e955382c6180070fd69697fad509ddb8de7c010f255176770ccc"
    end
  end

  resource "manual" do
    url "https://github.com/thecodeworm/whynot/releases/download/v0.5.0/whynot.1"
    sha256 "03b1c570dde97da5fafeb37ae57798a1352faa46ae25b65a1f064fd21c67447a"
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

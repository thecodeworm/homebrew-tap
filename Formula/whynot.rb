# Written by update.sh. Change that file instead.
class Whynot < Formula
  desc "Find out why a command works in your terminal but fails in cron or CI"
  homepage "https://github.com/thecodeworm/whynot"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.5.1/whynot-darwin-arm64"
      sha256 "9784a23d3e79cfd6324578ff93846627301a27fd3de46972f44526fceebfc6f7"
    end
    on_intel do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.5.1/whynot-darwin-amd64"
      sha256 "adee7abfdf817e3cf9f50fb7d9c360b3b8c0f37778e3de1f589388741b2c7a57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.5.1/whynot-linux-arm64"
      sha256 "7cc4c23648ec6da572189fd8a3c0fc95ef081e22911e665acc5c41758ba400ca"
    end
    on_intel do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.5.1/whynot-linux-amd64"
      sha256 "2a3e34f9e23dd1d2c83b536699d54c814fadf24e867cb10d77bb48422be78704"
    end
  end

  resource "manual" do
    url "https://github.com/thecodeworm/whynot/releases/download/v0.5.1/whynot.1"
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

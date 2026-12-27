#!/bin/sh
# Points the formula at the latest whynot release.
set -eu
cd "$(dirname "$0")"
repo=https://github.com/thecodeworm/whynot
tag=$(curl -fsSLo /dev/null -w '%{url_effective}' "$repo/releases/latest")
tag=${tag##*/}
printf '%s\n' "$tag" | grep -qxE 'v[0-9]+\.[0-9]+\.[0-9]+' || { echo "unexpected version: $tag" >&2; exit 1; }

# Never go back, for example when a fix for an older version comes out later.
now=$(sed -n 's/^  version "\(.*\)"$/\1/p' Formula/whynot.rb)
newest=$(printf '%s\n' "$now" "${tag#v}" | sort -t . -k 1,1n -k 2,2n -k 3,3n | tail -n 1)
if [ "$newest" != "${tag#v}" ]; then
  echo "keeping whynot $now, because the latest release is older: $tag"
  exit
fi

sums=$(curl -fsSL "$repo/releases/download/$tag/checksums.txt")
sum() {
  s=$(printf '%s\n' "$sums" | awk -v f="$1" '$2 == f { print $1 }')
  case $s in *[!0-9a-f]*) s= ;; esac # also when there are two
  [ ${#s} = 64 ] || { echo "no checksum for $1" >&2; exit 1; }
  echo "$s"
}
# One on each line: with two, sh only notices when the last one fails.
mac_arm=$(sum whynot-darwin-arm64)
mac_intel=$(sum whynot-darwin-amd64)
linux_arm=$(sum whynot-linux-arm64)
linux_intel=$(sum whynot-linux-amd64)
manual=$(sum whynot.1)
cat > Formula/whynot.rb <<EOF
# Written by update.sh. Change that file instead.
class Whynot < Formula
  desc "Find out why a command works in your terminal but fails in cron or CI"
  homepage "$repo"
  version "${tag#v}"
  license "MIT"

  on_macos do
    on_arm do
      url "$repo/releases/download/$tag/whynot-darwin-arm64"
      sha256 "$mac_arm"
    end
    on_intel do
      url "$repo/releases/download/$tag/whynot-darwin-amd64"
      sha256 "$mac_intel"
    end
  end

  on_linux do
    on_arm do
      url "$repo/releases/download/$tag/whynot-linux-arm64"
      sha256 "$linux_arm"
    end
    on_intel do
      url "$repo/releases/download/$tag/whynot-linux-amd64"
      sha256 "$linux_intel"
    end
  end

  resource "manual" do
    url "$repo/releases/download/$tag/whynot.1"
    sha256 "$manual"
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
EOF
echo "whynot $tag"

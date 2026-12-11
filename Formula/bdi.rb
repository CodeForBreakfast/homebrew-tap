class Bdi < Formula
  desc "Trees of work from beads trackers, with what each agent is doing on its bead"
  homepage "https://github.com/CodeForBreakfast/beady-eye"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.51.1/bdi-aarch64-apple-darwin"
      sha256 "5db9327aec4e2cf1ef65bc9f3554df570a8799a66a40370b43ec4587d3595e4f"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.51.1/bdi-x86_64-apple-darwin"
      sha256 "9000c1832ba08f5a6a1bfee72607f54493376bb934471ed51ea9ec79a6d8ef65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.51.1/bdi-aarch64-unknown-linux-musl"
      sha256 "491440a8f8427a07dbefc80716c5367b83fad109a5a47c661faf4222e7576e0b"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.51.1/bdi-x86_64-unknown-linux-musl"
      sha256 "a65c58b7cbd8802f8b0b9120320979e626e0ee9be19b168f5dfb4df941813029"
    end
  end

  def install
    bin.install Dir["bdi-*"].first => "bdi"
  end

  test do
    assert_match "bdi #{version}", shell_output("#{bin}/bdi --version")
  end
end

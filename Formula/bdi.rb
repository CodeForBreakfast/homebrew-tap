class Bdi < Formula
  desc "Trees of work from beads trackers, with what each agent is doing on its bead"
  homepage "https://github.com/CodeForBreakfast/beady-eye"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.1/bdi-aarch64-apple-darwin"
      sha256 "c71db20ddf2fc5351f3afb0cf60d5234035cd0eae8600fb21222262389e553bf"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.1/bdi-x86_64-apple-darwin"
      sha256 "43852d8ef3968879a92ce54d16c0193e9cc0fdf48adfb5f73a5fd16db7351452"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.1/bdi-aarch64-unknown-linux-musl"
      sha256 "025938a8fe3e7198109e789f8356d04037b5e0f16bf5f7316e0c8215284a8d5b"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.1/bdi-x86_64-unknown-linux-musl"
      sha256 "532617d0f18b896bed2bf6a9630f023812a78208748627321b756f0cf4a40074"
    end
  end

  def install
    bin.install Dir["bdi-*"].first => "bdi"
  end

  test do
    assert_match "bdi #{version}", shell_output("#{bin}/bdi --version")
  end
end

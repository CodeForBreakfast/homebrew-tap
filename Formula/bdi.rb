class Bdi < Formula
  desc "Trees of work from beads trackers, with what each agent is doing on its bead"
  homepage "https://github.com/CodeForBreakfast/beady-eye"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.49.0/bdi-aarch64-apple-darwin"
      sha256 "b80266be553d09a774eb1894262ef968179e880fcf1bbe37459e48436411df3d"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.49.0/bdi-x86_64-apple-darwin"
      sha256 "8068a2e3302b3a2da0d23771646c12c21171dce76e8d9d56ce9cc3fffd271982"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.49.0/bdi-aarch64-unknown-linux-musl"
      sha256 "bf597bc8f70220b185f8388def1722342878a1d3b9b46b29cea5c546cbe2ce7a"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.49.0/bdi-x86_64-unknown-linux-musl"
      sha256 "f2fe240922de27ef35b23a711a591ba98fab0e145b27d9ebe1a3450c37aeaf0f"
    end
  end

  def install
    bin.install Dir["bdi-*"].first => "bdi"
  end

  test do
    assert_match "bdi #{version}", shell_output("#{bin}/bdi --version")
  end
end

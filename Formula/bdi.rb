class Bdi < Formula
  desc "Trees of work from beads trackers, with what each agent is doing on its bead"
  homepage "https://github.com/CodeForBreakfast/beady-eye"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.55.1/bdi-aarch64-apple-darwin"
      sha256 "010a693cee4e9e5266124dc2ad0b00c359f1ebe899e1dce0b56e8094004f2549"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.55.1/bdi-x86_64-apple-darwin"
      sha256 "46eb3b645054d81b178023544240a583ce32ee0ba698cb56b8c0047d04adb608"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.55.1/bdi-aarch64-unknown-linux-musl"
      sha256 "6b8a547e212e6d7c3d48fd7957641d1e8d8c84bc2571d5cd767069074216ac9e"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.55.1/bdi-x86_64-unknown-linux-musl"
      sha256 "68a3a55768343f3e61affb07140030683189ed56c629a1d27e663e61bf4cb942"
    end
  end

  def install
    bin.install Dir["bdi-*"].first => "bdi"
  end

  test do
    assert_match "bdi #{version}", shell_output("#{bin}/bdi --version")
  end
end

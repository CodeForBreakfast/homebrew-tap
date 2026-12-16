class Bdi < Formula
  desc "Trees of work from beads trackers, with what each agent is doing on its bead"
  homepage "https://github.com/CodeForBreakfast/beady-eye"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.52.0/bdi-aarch64-apple-darwin"
      sha256 "b16b4e616a5861eb1c96ef480c6b87f07aadf301bf33c278d2a87eb1eb24408e"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.52.0/bdi-x86_64-apple-darwin"
      sha256 "fae7e14fdc24c61843500a27aa3bdc418485248f622dbe15cea9d5620508be0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.52.0/bdi-aarch64-unknown-linux-musl"
      sha256 "83fad70f30d86cf95148abc61ad455cf027c146d20eeda2ef243c60010c937f0"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.52.0/bdi-x86_64-unknown-linux-musl"
      sha256 "059072ef9700e1b00470a6c29f29e2b26fcbcb5d3c92719565eae46f7fe2d531"
    end
  end

  def install
    bin.install Dir["bdi-*"].first => "bdi"
  end

  test do
    assert_match "bdi #{version}", shell_output("#{bin}/bdi --version")
  end
end

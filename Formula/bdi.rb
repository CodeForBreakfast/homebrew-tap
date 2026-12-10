class Bdi < Formula
  desc "Trees of work from beads trackers, with what each agent is doing on its bead"
  homepage "https://github.com/CodeForBreakfast/beady-eye"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.51.0/bdi-aarch64-apple-darwin"
      sha256 "e9807e3b6631e0c06bc502b784f2780fec7fdab926286db61f0800241f8875c9"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.51.0/bdi-x86_64-apple-darwin"
      sha256 "a0e568cc2ed3c2d594a16d5d48aa409f375055e2d93f4dc9c536b5cd5fb94883"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.51.0/bdi-aarch64-unknown-linux-musl"
      sha256 "0269eb08d9975d74ae94451f3128e26fcdb8f1a0798404326f892e993d81407f"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.51.0/bdi-x86_64-unknown-linux-musl"
      sha256 "f5097acc691f70e0575ef224493e6247c41128b51594422a60259e1cc0ecfd46"
    end
  end

  def install
    bin.install Dir["bdi-*"].first => "bdi"
  end

  test do
    assert_match "bdi #{version}", shell_output("#{bin}/bdi --version")
  end
end

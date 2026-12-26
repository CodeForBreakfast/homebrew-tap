class Bdi < Formula
  desc "Trees of work from beads trackers, with what each agent is doing on its bead"
  homepage "https://github.com/CodeForBreakfast/beady-eye"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.55.2/bdi-aarch64-apple-darwin"
      sha256 "291a54dab22d92150a247cf6ec3ec4c971e425b704d4dc3b2edc1a7b50144a1b"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.55.2/bdi-x86_64-apple-darwin"
      sha256 "161743be2c674863bb4c9f0f56544b6dfcf9329dec102187aa97333c06a1be55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.55.2/bdi-aarch64-unknown-linux-musl"
      sha256 "3134ce0e8f153e5cd87859c282c4a5a846ad06ce71f96e740ff5afe6f1cb94ba"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.55.2/bdi-x86_64-unknown-linux-musl"
      sha256 "ab28fdc76904dd034931ef8a7d45bb80d86dd17e89b4a656f2edd4e2e3a3d29d"
    end
  end

  def install
    bin.install Dir["bdi-*"].first => "bdi"
  end

  test do
    assert_match "bdi #{version}", shell_output("#{bin}/bdi --version")
  end
end

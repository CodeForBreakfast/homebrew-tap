class Bdi < Formula
  desc "Trees of work from beads trackers, with what each agent is doing on its bead"
  homepage "https://github.com/CodeForBreakfast/beady-eye"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.4/bdi-aarch64-apple-darwin"
      sha256 "e27988955577eff929e4c62ce8182352aaaa59409a1513e4e271e8bbf3b3eb51"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.4/bdi-x86_64-apple-darwin"
      sha256 "dd62a7294c12268df98d94cfb3ef4e819828f6cd6dd738ef6389a947465931a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.4/bdi-aarch64-unknown-linux-musl"
      sha256 "09db513e503f613659a9c5807d76ff9faebfb1f656865f9eabb256494ee6607f"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.4/bdi-x86_64-unknown-linux-musl"
      sha256 "8d885cb3f26bfe045f52c46ec96440f12b61be7d2b6b42d4f403747b3b4f8fc0"
    end
  end

  def install
    bin.install Dir["bdi-*"].first => "bdi"
  end

  test do
    assert_match "bdi #{version}", shell_output("#{bin}/bdi --version")
  end
end

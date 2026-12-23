class Bdi < Formula
  desc "Trees of work from beads trackers, with what each agent is doing on its bead"
  homepage "https://github.com/CodeForBreakfast/beady-eye"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.55.0/bdi-aarch64-apple-darwin"
      sha256 "431540120dcfcd773f62bddc9f2c0085b3840847d0a7e0a659154c56f49063f5"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.55.0/bdi-x86_64-apple-darwin"
      sha256 "82fd4dc647b0c21ec3a03053e9dfaa8c5ab16eca6703586ceb73a41c3a9bae9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.55.0/bdi-aarch64-unknown-linux-musl"
      sha256 "074bc2627f15c7d598d501d7d3dee3db1544c30aa7d7bc57468838c34216eee8"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.55.0/bdi-x86_64-unknown-linux-musl"
      sha256 "67bb1c1c087e77550081942ca865ccfd1842f9d49d38b7ef06794ddb08bfa50f"
    end
  end

  def install
    bin.install Dir["bdi-*"].first => "bdi"
  end

  test do
    assert_match "bdi #{version}", shell_output("#{bin}/bdi --version")
  end
end

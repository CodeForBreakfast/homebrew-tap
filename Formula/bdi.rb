class Bdi < Formula
  desc "Trees of work from beads trackers, with what each agent is doing on its bead"
  homepage "https://github.com/CodeForBreakfast/beady-eye"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.50.0/bdi-aarch64-apple-darwin"
      sha256 "93e2fba7ad48808ceed925156882f92f97d13532a3e1da9590de39782a0c2671"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.50.0/bdi-x86_64-apple-darwin"
      sha256 "2c49fae73820ed9071db59f6bd84b48a0c9c8f205b6cafdbf655865ed689bc48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.50.0/bdi-aarch64-unknown-linux-musl"
      sha256 "a8dc9a796b03750531c52929496339052490d2a3e64e0f845134d23367517701"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.50.0/bdi-x86_64-unknown-linux-musl"
      sha256 "01b28223e3ab9a663591614cef49fcff5c732e44d9151dcec09f15cbc7eafd01"
    end
  end

  def install
    bin.install Dir["bdi-*"].first => "bdi"
  end

  test do
    assert_match "bdi #{version}", shell_output("#{bin}/bdi --version")
  end
end

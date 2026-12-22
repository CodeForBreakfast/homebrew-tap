class Bdi < Formula
  desc "Trees of work from beads trackers, with what each agent is doing on its bead"
  homepage "https://github.com/CodeForBreakfast/beady-eye"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.2/bdi-aarch64-apple-darwin"
      sha256 "cd1cb6c9f89f54de54f6e902d64234cbcee85c9275e21d207cab0e9652c09762"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.2/bdi-x86_64-apple-darwin"
      sha256 "98e5315233831e9dc855dd6cb1b1b57bd8c0a5f154edd7ba4209f3894ea3a412"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.2/bdi-aarch64-unknown-linux-musl"
      sha256 "fef69fb7e2c3f8ea08c65d621800a044050a7a04ef6adb789b1a81361f7477c7"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.2/bdi-x86_64-unknown-linux-musl"
      sha256 "c46248e2b86b03f242a94e440701ebdde20e1fc8165c36d8d4cf478ec67f2df7"
    end
  end

  def install
    bin.install Dir["bdi-*"].first => "bdi"
  end

  test do
    assert_match "bdi #{version}", shell_output("#{bin}/bdi --version")
  end
end

class Bdi < Formula
  desc "Trees of work from beads trackers, with what each agent is doing on its bead"
  homepage "https://github.com/CodeForBreakfast/beady-eye"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.0/bdi-aarch64-apple-darwin"
      sha256 "a8f1c4105a8aae59034eef179aad97ec52d6e59d0e4086c00866a4bf2295b21d"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.0/bdi-x86_64-apple-darwin"
      sha256 "ba0b07202ef7c34d589e7cfb724dba867842972eece7450e737aeb7b8c84dd3d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.0/bdi-aarch64-unknown-linux-musl"
      sha256 "9b865dbe204f58948f3a8852a74c70c2ad9e80ac226b9f2707cc4db4062e72c4"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.0/bdi-x86_64-unknown-linux-musl"
      sha256 "2086c6b6fa7552435086482d730141b1720d6b373e220a0313a0d1e4c86907d1"
    end
  end

  def install
    bin.install Dir["bdi-*"].first => "bdi"
  end

  test do
    assert_match "bdi #{version}", shell_output("#{bin}/bdi --version")
  end
end

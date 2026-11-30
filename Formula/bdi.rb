class Bdi < Formula
  desc "Trees of work from beads trackers, with what each agent is doing on its bead"
  homepage "https://github.com/CodeForBreakfast/beady-eye"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.48.0/bdi-aarch64-apple-darwin"
      sha256 "fb3299f11768e936689c9057f19d75edd3873d6ef1a636376dff2840bc57111f"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.48.0/bdi-x86_64-apple-darwin"
      sha256 "be1168bfcfe4dae6ab1866559162ecb5e4924b4def31efb748c3353fefc91822"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.48.0/bdi-aarch64-unknown-linux-musl"
      sha256 "dbdd914ee382883fec0512f9d7fb5473f4b230addeb2893406b9c230023c21a1"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.48.0/bdi-x86_64-unknown-linux-musl"
      sha256 "82f671ea6123309214640124888b2251d037dbdd408f91884e61d4cc515e4b17"
    end
  end

  def install
    bin.install Dir["bdi-*"].first => "bdi"
  end

  test do
    assert_match "bdi #{version}", shell_output("#{bin}/bdi --version")
  end
end

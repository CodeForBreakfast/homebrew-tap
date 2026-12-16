class Bdi < Formula
  desc "Trees of work from beads trackers, with what each agent is doing on its bead"
  homepage "https://github.com/CodeForBreakfast/beady-eye"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.52.1/bdi-aarch64-apple-darwin"
      sha256 "d0319777b1a85e95ea87528e1c2c09cfb1effbee2de6f2d06dbe0b40ae72680b"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.52.1/bdi-x86_64-apple-darwin"
      sha256 "09aee07b5c1d25503f8e3804d3083e2ba172dd98621012f832d16dc547f49833"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.52.1/bdi-aarch64-unknown-linux-musl"
      sha256 "43bb53deda2eb5099e47572d2f1b5e5c5faac6728950ee17d7385631881b8280"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.52.1/bdi-x86_64-unknown-linux-musl"
      sha256 "1e5d30a3a4598f0597fe15c9968394810e8aec9fa9a194ff2554fb4157420384"
    end
  end

  def install
    bin.install Dir["bdi-*"].first => "bdi"
  end

  test do
    assert_match "bdi #{version}", shell_output("#{bin}/bdi --version")
  end
end

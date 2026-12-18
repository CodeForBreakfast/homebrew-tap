class Bdi < Formula
  desc "Trees of work from beads trackers, with what each agent is doing on its bead"
  homepage "https://github.com/CodeForBreakfast/beady-eye"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.53.0/bdi-aarch64-apple-darwin"
      sha256 "6660dd118ae811c336784b67e066db7c69454044bc8f3b51ab97c3ff37ffcb18"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.53.0/bdi-x86_64-apple-darwin"
      sha256 "cc780d443abea4b87caf33f794b3a4826f29c75fe6d7e34027bc11157f94d08a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.53.0/bdi-aarch64-unknown-linux-musl"
      sha256 "fba69539b05c7feea75d672d7de11e19e5c069a14c9309557f1edbc1fd15aae2"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.53.0/bdi-x86_64-unknown-linux-musl"
      sha256 "cb3dade7b8cf5ada9c63ed8c2a296d0987d1d0a9ff93f986854cf461c38425bd"
    end
  end

  def install
    bin.install Dir["bdi-*"].first => "bdi"
  end

  test do
    assert_match "bdi #{version}", shell_output("#{bin}/bdi --version")
  end
end

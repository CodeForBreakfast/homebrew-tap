class Bdi < Formula
  desc "Trees of work from beads trackers, with what each agent is doing on its bead"
  homepage "https://github.com/CodeForBreakfast/beady-eye"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.3/bdi-aarch64-apple-darwin"
      sha256 "401b5309001891cb09adcb5ba91ba13f3b4a6e81b5d883a43db67ad4dbd5c8de"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.3/bdi-x86_64-apple-darwin"
      sha256 "7bdf71c2ed0c92d37da45b09c3ae1a0b4f09bff7b2167589436f9451fd804b0a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.3/bdi-aarch64-unknown-linux-musl"
      sha256 "c6baf3758609a6a9a7bf1b34f35a659a1658d93841c8793658bc6c8f8c1bfc84"
    end

    on_intel do
      url "https://github.com/CodeForBreakfast/beady-eye/releases/download/v0.54.3/bdi-x86_64-unknown-linux-musl"
      sha256 "62406531a4abf5c523c224f000bae52eab117ddca76d30b1e6f1fe0cdd539ad7"
    end
  end

  def install
    bin.install Dir["bdi-*"].first => "bdi"
  end

  test do
    assert_match "bdi #{version}", shell_output("#{bin}/bdi --version")
  end
end

class Beyondtty < Formula
  desc "AI-native terminal with block-oriented model and GPU-accelerated rendering"
  homepage "https://github.com/PewterZz/Beyond"
  version "0.1.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/PewterZz/Beyond/releases/download/v#{version}/beyonder-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "399a18f158dfee9874dbb9a86993d734042bc4d6620809ce74e1d96b29c224e1"
    end

    on_intel do
      url "https://github.com/PewterZz/Beyond/releases/download/v#{version}/beyonder-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "671c12ce5d61bbea09695fd5e93ef979df76cd346a8b77753ef591daa6e9dd16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PewterZz/Beyond/releases/download/v#{version}/beyonder-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "774e69d838983b882712463da01576c825861068a603d1fcabdc3191812c31dc"
    end

    on_intel do
      url "https://github.com/PewterZz/Beyond/releases/download/v#{version}/beyonder-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0928ac758bf1e337efa9c71d323244d34d33c755d7ee0b24b5448d434656b80"
    end
  end

  def install
    bin.install "beyonder"
  end

  def caveats
    <<~EOS
      Beyond requires:
        - A GPU that supports wgpu (Metal on macOS, Vulkan/DX12 on Linux)
        - At least one LLM provider running for agent features (Ollama, llama.cpp, or MLX)
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beyonder --version 2>&1", 2)
  end
end

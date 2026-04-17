class Beyondtty < Formula
  desc "AI-native terminal with block-oriented model and GPU-accelerated rendering"
  homepage "https://github.com/PewterZz/Beyond"
  version "0.1.1"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/PewterZz/Beyond/releases/download/v#{version}/beyondtty-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "6345ff559e9570aaccc23b8fd88b9d578f7fd6ab8c33ef2578cd46c93667cc4d"
    end

    on_intel do
      url "https://github.com/PewterZz/Beyond/releases/download/v#{version}/beyondtty-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "28cacdce078d4d04027bf3fd74e0033831066ac9f931c318eee73647ea2350dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PewterZz/Beyond/releases/download/v#{version}/beyondtty-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "27780704a7904608adfb0fa8db3f478b9de4bdc15c5e73b74e861d7e23dd4eb5"
    end

    on_intel do
      url "https://github.com/PewterZz/Beyond/releases/download/v#{version}/beyondtty-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5be46d166f1fa827239cf58eb5e9b09b248243befdb7ec56b16b9da1423071e7"
    end
  end

  def install
    bin.install "beyondtty"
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
    assert_match version.to_s, shell_output("#{bin}/beyondtty --version 2>&1", 2)
  end
end

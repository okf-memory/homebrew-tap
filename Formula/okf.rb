class Okf < Formula
  desc "Domain-neutral, Git-native persistent project memory for AI agents (OKF v0.2)"
  homepage "https://github.com/okf-memory/okf-agent-memory"
  version "0.9.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/okf-memory/okf-agent-memory/releases/download/v0.9.1/okf-darwin-arm64"
      sha256 "3d46b23c073876ad1aeb3651706b53dcb19c1c0c4ba4720fc650b030573936f1"

      def install
        bin.install "okf-darwin-arm64" => "okf"
      end
    else
      url "https://github.com/okf-memory/okf-agent-memory/releases/download/v0.9.1/okf-darwin-amd64"
      sha256 "126ac0f2e131992a33792bce32bc48ebb84c0cc27e8ded9b54594a0a04275a93"

      def install
        bin.install "okf-darwin-amd64" => "okf"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/okf-memory/okf-agent-memory/releases/download/v0.9.1/okf-linux-arm64"
      sha256 "b96d3a2b1d8228e59c410e9479ab66d298b39f70175b3147f1d5d07b1816397b"

      def install
        bin.install "okf-linux-arm64" => "okf"
      end
    else
      url "https://github.com/okf-memory/okf-agent-memory/releases/download/v0.9.1/okf-linux-amd64"
      sha256 "0f3659a7b066b32c51c170d19f42a51cf714f642f7fe8632896f400feed517e5"

      def install
        bin.install "okf-linux-amd64" => "okf"
      end
    end
  end

  test do
    assert_match "okf version #{version}", shell_output("#{bin}/okf version")
    (testpath/"knowledge").mkpath
    system "#{bin}/okf", "init", testpath/"knowledge"
    assert_predicate testpath/"knowledge/index.md", :exist?
  end
end

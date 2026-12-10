class Okf < Formula
  desc "Domain-neutral, Git-native persistent project memory for AI agents (OKF v0.2)"
  homepage "https://github.com/okf-memory/okf-agent-memory"
  version "0.9.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/okf-memory/okf-agent-memory/releases/download/v0.9.2/okf-darwin-arm64"
      sha256 "840b7e9c87f04570c33e82bffa5f4602c1357b9cfadd6991deb985095c2cb3a5"

      def install
        bin.install "okf-darwin-arm64" => "okf"
      end
    else
      url "https://github.com/okf-memory/okf-agent-memory/releases/download/v0.9.2/okf-darwin-amd64"
      sha256 "bc3b5628ef37c1596e21fd0fec9d907e0846bc018b4f833409a7899ebda3cce9"

      def install
        bin.install "okf-darwin-amd64" => "okf"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/okf-memory/okf-agent-memory/releases/download/v0.9.2/okf-linux-arm64"
      sha256 "d0d7a0bb126fcb89fe61f72daf85fca3fb9cd689c8e019d451122a5ea3814cf6"

      def install
        bin.install "okf-linux-arm64" => "okf"
      end
    else
      url "https://github.com/okf-memory/okf-agent-memory/releases/download/v0.9.2/okf-linux-amd64"
      sha256 "1713591cdbd2f148cb0b215ef32e92de5ddf2d0a66c087161bd6f6f3d92676f0"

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

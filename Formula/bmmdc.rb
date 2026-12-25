class Bmmdc < Formula
  desc "Browser-free Mermaid CLI in pure Blood (13 diagram families, zero Chrome)"
  homepage "https://github.com/jb381/bmmdc"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jb381/bmmdc/releases/download/v0.4.1/bmmdc-v0.4.1-macos-arm64.tar.gz"
      sha256 "b6207d8d7f4a5ac410405d92cd1787d4cc501f9fc50cc53145703a9bb6fad367"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jb381/bmmdc/releases/download/v0.4.1/bmmdc-v0.4.1-linux-x86_64.tar.gz"
      sha256 "b68aa5cda08fde2e07c2e9a5257956709bfe4a2276e182bc48a04f80e9189138"
    end
    on_arm do
      url "https://github.com/jb381/bmmdc/releases/download/v0.4.1/bmmdc-v0.4.1-linux-arm64.tar.gz"
      sha256 "f23e9999c31683af7b70360bb7b59dc4b343b2b2953ed6f80e2349beba56b1df"
    end
  end

  def install
    bin.install "bmmdc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bmmdc --version")
    (testpath/"diagram.mmd").write("flowchart LR\n  A[Blood] --> B[Fast]\n")
    system bin/"bmmdc", "-i", testpath/"diagram.mmd", "-o", testpath/"out.svg", "-q"
    assert_predicate testpath/"out.svg", :exist?
    assert_match "<svg ", (testpath/"out.svg").read
  end
end

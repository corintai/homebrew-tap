class Codel < Formula
  desc "Compile, test and run Codel decision policies"
  homepage "https://github.com/corintai/Codel"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-darwin-arm64.tar.gz"
      sha256 "936a260a25eb624860d00403dae21e532f4909371363c7bed970f42e33feb8ea"
    end

    on_intel do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-darwin-x64.tar.gz"
      sha256 "591333a6264389440b299988ea1159d5718a4610bbc765a851c4930b4278221f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-linux-arm64.tar.gz"
      sha256 "7175e7d7ed3e4d2aae36459bef4a0206cf837a6fb127652e0c13ba943a977e03"
    end

    on_intel do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-linux-x64.tar.gz"
      sha256 "1fb92389b8c0b0c5c02db7f14a4c63a62b40c2d91b10ce76157ef9ae23848c2e"
    end
  end

  def install
    bin.install "codel"
  end

  test do
    assert_equal "codel-cli #{version}", shell_output("#{bin}/codel --version").strip
    system bin/"codel", "init", "--root", testpath/"demo"
    system bin/"codel", "test", "--root", testpath/"demo"
  end
end

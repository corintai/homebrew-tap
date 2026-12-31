class Codel < Formula
  desc "Compile, test and run Codel decision policies"
  homepage "https://github.com/corintai/Codel"
  version "0.1.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-darwin-arm64.tar.gz"
      sha256 "0e33c03a0a6630d958c5f6dffb53039e458bef36ea7d022d40b4e1f708e55235"
    end

    on_intel do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-darwin-x64.tar.gz"
      sha256 "ec5377ba3fde1c244ae1da06646a390d5281ca17134381163be18cf297173c24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-linux-arm64.tar.gz"
      sha256 "abae18b5974085bca9c14171bb59f1e512edce349d757b5c45e1ea0bfe0d217c"
    end

    on_intel do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-linux-x64.tar.gz"
      sha256 "fafccd3d3d734c8fb1e873b22a2dede782835111ad583f10ffd169bdf6ba06af"
    end
  end

  def install
    bin.install "codel"
  end

  test do
    assert_equal "codel-cli #{version} (Standard)", shell_output("#{bin}/codel --version").strip
    system bin/"codel", "init", "--policy", testpath/"demo"
    system bin/"codel", "test", "--no-daemon", "--policy", testpath/"demo"
  end
end

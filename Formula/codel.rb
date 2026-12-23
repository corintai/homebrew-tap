class Codel < Formula
  desc "Compile, test and run Codel decision policies"
  homepage "https://github.com/corintai/Codel"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-darwin-arm64.tar.gz"
      sha256 "c9476dc923643b9b4c2e23b8dc3579132271c6bd506d1edf69be1042a53fc46a"
    end

    on_intel do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-darwin-x64.tar.gz"
      sha256 "dbb56c2cac19b3e2012cb95f4511ffbb89ee4f95d1a3d84a60339ab33c66f389"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-linux-arm64.tar.gz"
      sha256 "650c465c79e81a6eca442b86bc9556b01f5f3aa1df647784bacc04c30e2e759b"
    end

    on_intel do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-linux-x64.tar.gz"
      sha256 "474d5cd3464b8aa76a52a503319d9c35a2b00a7d98155b66b32e8469d8fa2089"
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

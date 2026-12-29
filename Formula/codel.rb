class Codel < Formula
  desc "Compile, test and run Codel decision policies"
  homepage "https://github.com/corintai/Codel"
  version "0.1.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-darwin-arm64.tar.gz"
      sha256 "495b169f6a9e2a6c0d85033b3c6932d462962ec2df64dd8ba3bb06941a46ee2a"
    end

    on_intel do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-darwin-x64.tar.gz"
      sha256 "db932f2ed18f4f9fcbd7705259df49f14919321be2466382877d64b35f88e50a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-linux-arm64.tar.gz"
      sha256 "5736f6cdec1bc57c911f04033785bbb2948f887158eddd309f7967956eda2ff2"
    end

    on_intel do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-linux-x64.tar.gz"
      sha256 "434d22fe51e1440a55a94c632f5e9230407fe6d637d20ecd0bc299e8fcf041ef"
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

class Codel < Formula
  desc "Compile, test and run Codel decision policies"
  homepage "https://github.com/corintai/Codel"
  version "0.1.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-darwin-arm64.tar.gz"
      sha256 "161f4b2156349af8ca794be4530901101688a0ed68c96e35ca4da7bcab65f217"
    end

    on_intel do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-darwin-x64.tar.gz"
      sha256 "3f8c2b34266e3c2c13568bfb3ebe1146f9faa42b0e1e1b4abefe95c0839b86a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-linux-arm64.tar.gz"
      sha256 "eb2a908d6a7bf0086a956d6973980fdebe0fae7eedd0fb461138368e4fce671a"
    end

    on_intel do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-linux-x64.tar.gz"
      sha256 "ce92cf12c0d741ec645e4a1190eb9c0975449e165551de6de98eb58919b472c0"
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

class Codel < Formula
  desc "Compile, test and run Codel decision policies"
  homepage "https://github.com/corintai/Codel"
  version "0.1.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-darwin-arm64.tar.gz"
      sha256 "275887b12003bebaebfd67fc3962380d4643b0052ea9750bbf2d6f1e082b931d"
    end

    on_intel do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-darwin-x64.tar.gz"
      sha256 "2809977d55da2ae604ac2c646405503d5b36903edfca48b6b1055938ec40baaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-linux-arm64.tar.gz"
      sha256 "e87d371f25fe6408f16bd8b5efba62d84e6e8254fe61fba214450884d2e60fb3"
    end

    on_intel do
      url "https://github.com/corintai/Codel/releases/download/v#{version}/codel-cli-#{version}-linux-x64.tar.gz"
      sha256 "ed25b61de7159736aa4409a090114d6de0594fe2b32f1e2e9a73fb69f8642c4e"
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

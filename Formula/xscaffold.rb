class Xscaffold < Formula
  desc "Create a new Xcode project reproducibly, from one configuration file"
  homepage "https://github.com/g761007/xcode-project-scaffold"
  url "https://github.com/g761007/xcode-project-scaffold/releases/download/v0.4.0/xscaffold-v0.4.0-macos-universal.tar.gz"
  sha256 "771b6ded119b179064b89bd84d3e6a556d2d43a3c372a83c2946eb87016e9cbb"
  license "MIT"

  depends_on "xcodegen"
  depends_on :macos

  def install
    bin.install "xscaffold"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/xscaffold --version").strip
  end
end

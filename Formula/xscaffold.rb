class Xscaffold < Formula
  desc "Create a new Xcode project reproducibly, from one configuration file"
  homepage "https://github.com/g761007/xcode-project-scaffold"
  url "https://github.com/g761007/xcode-project-scaffold/releases/download/v0.5.0/xscaffold-v0.5.0-macos-universal.tar.gz"
  sha256 "53be6d470aab93aa9586edc5994136add2a0ca4db1526bd508866698a1f02588"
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

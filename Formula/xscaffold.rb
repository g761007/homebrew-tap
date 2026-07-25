class Xscaffold < Formula
  desc "Create a new Xcode project reproducibly, from one configuration file"
  homepage "https://github.com/g761007/xcode-project-scaffold"
  url "https://github.com/g761007/xcode-project-scaffold/releases/download/v0.6.1/xscaffold-v0.6.1-macos-universal.tar.gz"
  sha256 "54d3f6167431fd8bf4489820a78280f7e80a34fcee8658f8dc18564c84afef96"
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

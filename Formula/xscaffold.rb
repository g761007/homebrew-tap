class Xscaffold < Formula
  desc "Create a new Xcode project reproducibly, from one configuration file"
  homepage "https://github.com/g761007/xcode-project-scaffold"
  url "https://github.com/g761007/xcode-project-scaffold/releases/download/v0.6.0/xscaffold-v0.6.0-macos-universal.tar.gz"
  sha256 "a0a88b162ec60e58448355e2bcef1c984f5d63d272db27077e4a9616eb7e4c7a"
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

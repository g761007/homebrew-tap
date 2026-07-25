class Xscaffold < Formula
  desc "Create a new Xcode project reproducibly, from one configuration file"
  homepage "https://github.com/g761007/xcode-project-scaffold"
  url "https://github.com/g761007/xcode-project-scaffold/releases/download/v0.7.0/xscaffold-v0.7.0-macos-universal.tar.gz"
  sha256 "169a95c04e643c0351bea8653423d6836a36c58c54e88991940ea6a0cd16e966"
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

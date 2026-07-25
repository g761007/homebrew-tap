class Xscaffold < Formula
  desc "Create a new Xcode project reproducibly, from one configuration file"
  homepage "https://github.com/g761007/xcode-project-scaffold"
  url "https://github.com/g761007/xcode-project-scaffold/releases/download/v0.8.0/xscaffold-v0.8.0-macos-universal.tar.gz"
  sha256 "cfa049f784767be070d5ce5e8e1c8f16b70f8ea009068bb9b157bffc05ef7819"
  license "MIT"

  depends_on "xcodegen"
  depends_on :macos

  def install
    bin.install "xscaffold"
    generate_completions_from_executable(bin/"xscaffold", "--generate-completion-script")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/xscaffold --version").strip
    assert_match "xscaffold", (bash_completion/"xscaffold").read
  end
end

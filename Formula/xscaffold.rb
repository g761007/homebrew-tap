class Xscaffold < Formula
  desc "Create a new Xcode project reproducibly, from one configuration file"
  homepage "https://github.com/g761007/xcode-project-scaffold"
  url "https://github.com/g761007/xcode-project-scaffold/releases/download/v0.10.0/xscaffold-v0.10.0-macos-universal.tar.gz"
  sha256 "65bc3933d7e89beff3d557d93c15d774f21fb8d4513a40b3c982703f43bbe896"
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

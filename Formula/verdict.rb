class Verdict < Formula
  desc "CLI for authoring, validating, formatting, and running Verdict"
  homepage "https://useverdict.dev"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/useverdict/verdict/releases/download/%40useverdict%2Fcli%400.1.1/verdict-0.1.1-darwin-arm64.tar.gz"
      sha256 "fc15dafaecf8331b9d9eb8bcff3f8085fe25bfc6db10803c1ad38c7f95dd6bd6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/useverdict/verdict/releases/download/%40useverdict%2Fcli%400.1.1/verdict-0.1.1-linux-arm64.tar.gz"
      sha256 "4aa99a8ffee0221152145a74dd450bab821658aff147b595feb3d45c137a4bc0"
    end
    on_intel do
      url "https://github.com/useverdict/verdict/releases/download/%40useverdict%2Fcli%400.1.1/verdict-0.1.1-linux-x64.tar.gz"
      sha256 "f4308ec9f72d6e65990818e95d85fea2eb27c5c03923e89a6668fbcfd5d30ae3"
    end
  end

  def install
    bin.install "verdict"
  end

  test do
    assert_match "validate", shell_output("#{bin}/verdict commands --json")
  end
end

class Verdict < Formula
  desc "CLI for authoring, validating, formatting, and running Verdict"
  homepage "https://useverdict.dev"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/useverdict/verdict/releases/download/%40useverdict%2Fcli%400.2.0/verdict-0.2.0-darwin-arm64.tar.gz"
      sha256 "0875124f5ff01a6ba93f0fed27b95a393f3a12c060a952a8df6aa652cce0fab6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/useverdict/verdict/releases/download/%40useverdict%2Fcli%400.2.0/verdict-0.2.0-linux-arm64.tar.gz"
      sha256 "cf382e7d2208d69e46b4453035c14d67a923da94fafd8971384114da4ef34130"
    end
    on_intel do
      url "https://github.com/useverdict/verdict/releases/download/%40useverdict%2Fcli%400.2.0/verdict-0.2.0-linux-x64.tar.gz"
      sha256 "a5eaab53b0637753da61b74bd4662d2c0e06f6b9f0b1cc10641e0d96c55aec80"
    end
  end

  def install
    bin.install "verdict"
  end

  test do
    assert_match "validate", shell_output("#{bin}/verdict commands --json")
  end
end

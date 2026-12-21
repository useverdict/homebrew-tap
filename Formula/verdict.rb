class Verdict < Formula
  desc "CLI for authoring, validating, formatting, and running Verdict"
  homepage "https://useverdict.dev"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/useverdict/verdict/releases/download/%40useverdict%2Fcli%400.3.1/verdict-0.3.1-darwin-arm64.tar.gz"
      sha256 "abec261789d48ca1a4040db385d729612450f8579158ff1488f4d4c68b185e74"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/useverdict/verdict/releases/download/%40useverdict%2Fcli%400.3.1/verdict-0.3.1-linux-arm64.tar.gz"
      sha256 "ceb2fab577354dd8768841c39100aedb7464ef8c66177413092e3a3482299b78"
    end
    on_intel do
      url "https://github.com/useverdict/verdict/releases/download/%40useverdict%2Fcli%400.3.1/verdict-0.3.1-linux-x64.tar.gz"
      sha256 "338ce5518a4e3894feb1873c0fd36df02aa014e36ce96059293591abd69438e9"
    end
  end

  def install
    bin.install "verdict"
  end

  test do
    assert_match "validate", shell_output("#{bin}/verdict commands --json")
  end
end

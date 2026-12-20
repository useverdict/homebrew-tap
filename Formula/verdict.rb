class Verdict < Formula
  desc "CLI for authoring, validating, formatting, and running Verdict"
  homepage "https://useverdict.dev"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/useverdict/verdict/releases/download/%40useverdict%2Fcli%400.3.0/verdict-0.3.0-darwin-arm64.tar.gz"
      sha256 "1acba37b105824054fe825407f62292b94b8802d250b683093e0ec87a925a6e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/useverdict/verdict/releases/download/%40useverdict%2Fcli%400.3.0/verdict-0.3.0-linux-arm64.tar.gz"
      sha256 "928a40ff90330afba72b3b7b9ee79b1c27191987053c4f6d65c0b4b0ce32c709"
    end
    on_intel do
      url "https://github.com/useverdict/verdict/releases/download/%40useverdict%2Fcli%400.3.0/verdict-0.3.0-linux-x64.tar.gz"
      sha256 "f773825605b87bc63e5aa7f76bb45682303b0ddbfc909f8c34d7ade7af2e6dde"
    end
  end

  def install
    bin.install "verdict"
  end

  test do
    assert_match "validate", shell_output("#{bin}/verdict commands --json")
  end
end

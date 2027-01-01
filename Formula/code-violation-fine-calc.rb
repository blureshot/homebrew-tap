class CodeViolationFineCalc < Formula
  desc "Municipal code fine calculator"
  homepage "https://github.com/blureshot/code-violation-fine-calc"
  url "https://github.com/blureshot/code-violation-fine-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "c2a5f45e376c18ce6b74bd778f526cc877d48d917b698e2b49c866f443a842fa"
  license "MIT"

  def install
    bin.install "cli.py" => "code-violation-fine-calc"
  end

  test do
    assert_match "--stdin", shell_output("#{bin}/code-violation-fine-calc --help")
  end
end

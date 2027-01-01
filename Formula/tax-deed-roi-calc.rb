class TaxDeedRoiCalc < Formula
  desc "Tax deed maximum bid calculator"
  homepage "https://github.com/blureshot/tax-deed-roi-calc"
  url "https://github.com/blureshot/tax-deed-roi-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "7c3ea08707ebb0cf3444236f5ee19105909e86985456c3081ca0339a2103651d"
  license "MIT"

  def install
    bin.install "cli.py" => "tax-deed-roi-calc"
  end

  test do
    assert_match "--stdin", shell_output("#{bin}/tax-deed-roi-calc --help")
  end
end

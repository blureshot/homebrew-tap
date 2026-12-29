class UsNpiLuhnTaxonomyCalc < Formula
  desc "Offline US NPI validator: Luhn check digit with the 80840 prefix"
  homepage "https://github.com/blureshot/us-npi-luhn-taxonomy-calc"
  url "https://github.com/blureshot/us-npi-luhn-taxonomy-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "8908b68e5bdd275901ffd83497357442af98df01001371e152ad1de504c51a2d"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"npi-calc").write_env_script libexec/"bin/npi-calc.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    assert_match "1234567893  valid", shell_output("#{bin}/npi-calc 1234567893")
    assert_match "check digit should be 3, got 0", shell_output("#{bin}/npi-calc 1234567890", 3)
    assert_equal "1234567893\n", shell_output("#{bin}/npi-calc --check-digit 123456789")
  end
end

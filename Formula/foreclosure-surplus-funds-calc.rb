class ForeclosureSurplusFundsCalc < Formula
  desc "Foreclosure sale proceeds waterfall and surplus funds calculator"
  homepage "https://github.com/blureshot/foreclosure-surplus-funds-calc"
  url "https://github.com/blureshot/foreclosure-surplus-funds-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "82706f4faaa727d41c10e4b58b64a2b870c6eb804c094f58475e9983b2af0655"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"surplus-calc").write_env_script libexec/"bin/surplus-calc.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = pipe_output("#{bin}/surplus-calc - --sale 1000", "Bank,1,600\nHOA,2,300\n")
    assert_match "Surplus funds   $100.00", output
    assert_match "Break-even sale $900.00", output
  end
end

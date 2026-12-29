class BuildingPermitFeeScopeCalc < Formula
  desc "Building permit fee, plan review and inspection checklist estimator"
  homepage "https://github.com/blureshot/building-permit-fee-scope-calc"
  url "https://github.com/blureshot/building-permit-fee-scope-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "bff803c13201ca57dd4e58b02a9db1b3d953ee0b155a68648a26ded1b75fe069"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"permit-calc").write_env_script libexec/"bin/permit-calc.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = shell_output("#{bin}/permit-calc --area 2000 --cost 150 --trades electrical,plumbing,mechanical")
    assert_match "Valuation: $300,000.00", output
    assert_match "Estimated total                        $4,523.15", output
  end
end

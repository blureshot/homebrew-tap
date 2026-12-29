class FmcsaHosComplianceCalc < Formula
  desc "FMCSA Hours of Service calculator for property-carrying drivers"
  homepage "https://github.com/blureshot/fmcsa-hos-compliance-calc"
  url "https://github.com/blureshot/fmcsa-hos-compliance-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "0657b3b3328e77d08c6a36a7308bdfd9b63cc8113ce9ac6f616c5f8e45598d20"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"hos-calc").write_env_script libexec/"bin/hos-calc.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = shell_output("#{bin}/hos-calc --drive 6 --window 8.5 --since-break 6 --days 8,9,7,10,8,9,7")
    assert_match "Can still drive today: 3h 30m (limited by cycle)", output
  end
end

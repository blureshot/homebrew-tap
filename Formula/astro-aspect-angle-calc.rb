class AstroAspectAngleCalc < Formula
  desc "Ecliptic longitude converter and aspect angle calculator"
  homepage "https://github.com/blureshot/astro-aspect-angle-calc"
  url "https://github.com/blureshot/astro-aspect-angle-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "c732d63f3ce68438f91edcd11ced64b08f4ac423d4807c95e554ef9a2d3b0bb7"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"aspect-calc").write_env_script libexec/"bin/aspect-calc.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = shell_output("#{bin}/aspect-calc pair 10 100")
    assert_match "square 90", output
  end
end

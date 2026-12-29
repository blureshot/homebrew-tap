class CssPagedMediaPrintCalc < Formula
  desc "CSS @page print calculator: page size, margins, bleed, units and DPI"
  homepage "https://github.com/blureshot/css-paged-media-print-calc"
  url "https://github.com/blureshot/css-paged-media-print-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "2a8b8f5f38fec3cfad7585bce2c72fc8e51473df167a0b6716e5e035c869523b"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"print-calc").write_env_script libexec/"bin/print-calc.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = shell_output("#{bin}/print-calc --size A4 --margin '20mm 15mm' --bleed 3mm")
    assert_match "Content:  180 x 257 mm", output
    assert_match "2480 x 3508 px at 300 DPI", output
  end
end

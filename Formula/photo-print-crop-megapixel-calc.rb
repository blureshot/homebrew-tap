class PhotoPrintCropMegapixelCalc < Formula
  desc "Photo print crop, effective PPI, scan DPI and megapixel calculator"
  homepage "https://github.com/blureshot/photo-print-crop-megapixel-calc"
  url "https://github.com/blureshot/photo-print-crop-megapixel-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "dffcb6f051f57684c20f1c14e846a47869503b612fc90bb71870b580846745f5"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"photo-calc").write_env_script libexec/"bin/photo-calc.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = shell_output("#{bin}/photo-calc need 4x6in")
    assert_match "1200 x 1800 px", output
  end
end

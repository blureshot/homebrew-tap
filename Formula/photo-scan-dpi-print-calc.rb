class PhotoScanDpiPrintCalc < Formula
  desc "Scan DPI, pixels, print size and TIFF/JPEG size for photos and film"
  homepage "https://github.com/blureshot/photo-scan-dpi-print-calc"
  url "https://github.com/blureshot/photo-scan-dpi-print-calc/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "9ddccf16c382ed37a608bf466e73173b8b4e3e6f96bbeb8cf39eea65713f6503"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"scan-dpi").write_env_script libexec/"bin/scan-dpi.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = shell_output("#{bin}/scan-dpi 4x6 --dpi 600")
    assert_match "Pixels: 2,400 x 3,600 (8.6 MP)", output
  end
end

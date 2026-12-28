class LocalSeoGridRadiusCalc < Formula
  desc "Coordinate grid around a center point for local rank tracking"
  homepage "https://github.com/blureshot/local-seo-grid-radius-calc"
  url "https://github.com/blureshot/local-seo-grid-radius-calc/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "d3bbdbe074db70553ae8e89688c8bcd2cb87fe01045686bfe77e18421101ac57"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"geo-grid").write_env_script libexec/"bin/geo-grid.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = shell_output("#{bin}/geo-grid 40.7128,-74.0060 --size 3 --radius 2 --format csv")
    assert_match(%r{B2,2,2,40.712800,-74.006000,0,0,0,1}, output)
  end
end

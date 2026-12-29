class LeadCsvRadiusFilter < Formula
  desc "Filter a lead CSV to rows within a radius, sorted by distance"
  homepage "https://github.com/blureshot/lead-csv-radius-filter"
  url "https://github.com/blureshot/lead-csv-radius-filter/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "3861518616a06187d9c464e6005998b21c461787d0af7addc1491f91c35976b6"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"radius-filter").write_env_script libexec/"bin/radius-filter.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    csv = "name,lat,lng\nA,40,-74\nB,41,-74\n"
    output = pipe_output("#{bin}/radius-filter - --center 40,-74 --radius 50km --quiet", csv)
    assert_match "A,40,-74,0.000,N", output
    refute_match "B,41", output
  end
end

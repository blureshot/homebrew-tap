class VpsNvmeBandwidthCalc < Formula
  desc "Bilingual VPS sizing, monthly transfer and latency calculator"
  homepage "https://github.com/blureshot/vps-nvme-bandwidth-calc"
  url "https://github.com/blureshot/vps-nvme-bandwidth-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "6beaa3d5de0669f641b3593e56f78a18ef800a0abc23ffd462bac67ee7298ef2"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"vps-calc").write_env_script libexec/"bin/vps-calc.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = shell_output("#{bin}/vps-calc transfer --mbps 100 --util 30 --lang en")
    assert_match "9.72 TB per month", output
  end
end

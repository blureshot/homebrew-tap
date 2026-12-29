class ServerBandwidthRaidCalc < Formula
  desc "Server bandwidth, 95th percentile billing and RAID capacity calculator"
  homepage "https://github.com/blureshot/server-bandwidth-raid-calc"
  url "https://github.com/blureshot/server-bandwidth-raid-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "b44463c296d6bb2bace966cea1fb2e2526f1cee987e874aedfd34826bfc2fcef"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"bw-raid-calc").write_env_script libexec/"bin/bw-raid-calc.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    assert_match "24 TB", shell_output("#{bin}/bw-raid-calc raid 5 4x8TB")
    assert_match "98.62 TB", shell_output("#{bin}/bw-raid-calc traffic 1gbps --util 30")
  end
end

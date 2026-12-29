class CidrIpRangeCalc < Formula
  desc "IPv4 and IPv6 CIDR calculator: subnet details, range to CIDR, merge IP lists"
  homepage "https://github.com/blureshot/cidr-ip-range-calc"
  url "https://github.com/blureshot/cidr-ip-range-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "1fe8d89031a2bc7a08a12a02fc9e1105268b082cfaee2fdf90c8ce68734156ec"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"cidr-calc").write_env_script libexec/"bin/cidr-calc.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    info = shell_output("#{bin}/cidr-calc info 192.168.10.77/22")
    assert_match "255.255.252.0", info
    assert_match "192.168.11.255", info
    assert_equal "10.0.0.5/32\n10.0.0.6/31\n10.0.0.8/30\n", shell_output("#{bin}/cidr-calc range 10.0.0.5 10.0.0.11")
    assert_equal "10.0.0.0/24\n", pipe_output("#{bin}/cidr-calc merge - 2>/dev/null", "10.0.0.0/25\n10.0.0.128/25, 10.0.0.7\n")
  end
end

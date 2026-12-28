class VpsCostPerSpecCompare < Formula
  desc "Compare VPS plans by price per vCPU, GB of RAM, disk and traffic"
  homepage "https://github.com/blureshot/vps-cost-per-spec-compare"
  url "https://github.com/blureshot/vps-cost-per-spec-compare/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "cb9968aca46e5634156d206352f7864a3b0749c8c2982af77bc078feb53d97a7"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"vps-compare").write_env_script libexec/"bin/vps-compare.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = pipe_output("#{bin}/vps-compare - --format csv", "name,price,period,vcpu,ram\nA,60,yearly,2,4\n")
    assert_match(%r{A,,60,year,0,2,4,,,unmetered,5,2.5,1.25}, output)
  end
end

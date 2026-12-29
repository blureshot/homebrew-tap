class UptimeSlaDowntimeCalc < Formula
  desc "SLA and uptime math: allowed downtime, composite SLA, MTTR from incident logs"
  homepage "https://github.com/blureshot/uptime-sla-downtime-calc"
  url "https://github.com/blureshot/uptime-sla-downtime-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "1b0dc80521cde56223fa517f8770712f64427523a140480c0d28f11590b300b3"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"sla-calc").write_env_script libexec/"bin/sla-calc.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    assert_match "43m 50s", shell_output("#{bin}/sla-calc sla 99.9")
    assert_match "= 99.8001%", shell_output("#{bin}/sla-calc chain 99.9 99.9")
    log = "start,end\n2026-03-02T08:14:00Z,2026-03-02T08:31:00Z\n2026-03-02T08:25:00Z,2026-03-02T08:40:00Z\n"
    output = pipe_output("#{bin}/sla-calc incidents -", log)
    assert_match "2 in the log, 1 outage(s) after merging overlaps", output
    assert_match "Downtime 26m", output
  end
end

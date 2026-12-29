class TldDomainListStatsCalc < Formula
  desc "Clean and dedupe domain lists, find eTLD+1, group by TLD, export CSV"
  homepage "https://github.com/blureshot/tld-domain-list-stats-calc"
  url "https://github.com/blureshot/tld-domain-list-stats-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "a2331922f794298ca91374dd0590e46685cb27fd55cf08ad24d62dc96e1e96d2"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"tld-stats").write_env_script libexec/"bin/tld-stats.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = pipe_output("#{bin}/tld-stats --csv", "https://www.a.com/x\nb.a.com\nshop.example.co.uk\n")
    assert_match "a.com,a.com,com,com,2,b", output
    assert_match "example.co.uk,example.co.uk,co.uk,uk,1,shop", output
  end
end

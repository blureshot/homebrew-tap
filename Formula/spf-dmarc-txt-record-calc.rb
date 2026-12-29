class SpfDmarcTxtRecordCalc < Formula
  desc "Build and check SPF and DMARC TXT records, count SPF DNS lookups offline"
  homepage "https://github.com/blureshot/spf-dmarc-txt-record-calc"
  url "https://github.com/blureshot/spf-dmarc-txt-record-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "b664fcb91dab05fd464eb7ccc8d8e22a5cf3dc73c111ff279f37981d9d8bb018"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"dmarc-calc").write_env_script libexec/"bin/dmarc-calc.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    spf = shell_output("#{bin}/dmarc-calc spf 'v=spf1 mx include:_spf.example.net ip4:192.0.2.0/24 ~all' " \
                       "--nested _spf.example.net=3")
    assert_match "Lookups: 5 of 10 (2 in this record + 3 nested)", spf
    dmarc = shell_output("#{bin}/dmarc-calc build-dmarc --domain example.com --p reject --rua dmarc@example.com")
    assert_match "_dmarc.example.com IN TXT \"v=DMARC1; p=reject; rua=mailto:dmarc@example.com\"", dmarc
  end
end

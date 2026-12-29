class OshaTrirDartRateCalc < Formula
  desc "OSHA TRIR, DART, LTIR and Severity Rate from 300A cases and hours"
  homepage "https://github.com/blureshot/osha-trir-dart-rate-calc"
  url "https://github.com/blureshot/osha-trir-dart-rate-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "aa72ca084499cd6d331bd03c133b5006a8ca612936f5ea37670a2c84d8140176"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"osha-rate").write_env_script libexec/"bin/osha-rate.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = shell_output("#{bin}/osha-rate --recordable 6 --dart 3 --lost 2 --days 25 --hours 400000 --industry construction")
    assert_match "TRIR 3.00  DART 1.50  LTIR 1.00  Severity 12.50", output
    assert_match "at most 4 recordable", shell_output("#{bin}/osha-rate --max-cases --target 2.0 --hours 400000")
  end
end

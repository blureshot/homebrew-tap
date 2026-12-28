class SmsSegmentE164Calc < Formula
  desc "SMS segment counter, E.164 phone number checker and OTP template lint"
  homepage "https://github.com/blureshot/sms-segment-e164-calc"
  url "https://github.com/blureshot/sms-segment-e164-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "01dd05bd9c7823b2cf071c5ff603849c0dae43a69372fcbb72fb88f5a4a633d5"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"sms-calc").write_env_script libexec/"bin/sms-calc.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = shell_output("#{bin}/sms-calc segments \"Your code is 123456\"")
    assert_match "1 segment", output
  end
end

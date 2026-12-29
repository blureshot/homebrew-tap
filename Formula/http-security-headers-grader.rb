class HttpSecurityHeadersGrader < Formula
  desc "Offline HTTP security headers grader with an A to F grade"
  homepage "https://github.com/blureshot/http-security-headers-grader"
  url "https://github.com/blureshot/http-security-headers-grader/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "f23ec50be7f8e2ab343b6f8bb9232f96468f6a22d643a4ee0e775570dbdeff78"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"sec-headers").write_env_script libexec/"bin/sec-headers.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    assert_match "Grade F (20/100), 1 headers", pipe_output("#{bin}/sec-headers", "X-Content-Type-Options: nosniff\n")
    assert_match "Content-Security-Policy", pipe_output("#{bin}/sec-headers --json", "Content-Security-Policy: default-src 'self'\n")
  end
end

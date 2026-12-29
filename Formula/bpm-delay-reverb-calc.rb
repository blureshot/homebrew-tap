class BpmDelayReverbCalc < Formula
  desc "BPM to delay ms, LFO Hz and reverb pre-delay calculator"
  homepage "https://github.com/blureshot/bpm-delay-reverb-calc"
  url "https://github.com/blureshot/bpm-delay-reverb-calc/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "0877b03d5e6213c3eee0f9b895329b251168e1732310ba91d209db3c58601180"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"bpm-ms").write_env_script libexec/"bin/bpm-ms.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = shell_output("#{bin}/bpm-ms 120")
    assert_match(%r{1/4 +500.0 ms +750.0 ms}, output)
    assert_match "== 128 --rate 48000", pipe_output(bin/"bpm-ms", "120\n128 --rate 48000\n")
  end
end

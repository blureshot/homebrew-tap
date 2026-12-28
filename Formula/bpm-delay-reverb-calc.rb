class BpmDelayReverbCalc < Formula
  desc "BPM to delay ms, LFO Hz and reverb pre-delay calculator"
  homepage "https://github.com/blureshot/bpm-delay-reverb-calc"
  url "https://github.com/blureshot/bpm-delay-reverb-calc/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "f91de6ab4a7a63f1abbf84455b751b6327bd80ffd7215806519293bdeeea5ed1"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"bpm-ms").write_env_script libexec/"bin/bpm-ms.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = shell_output("#{bin}/bpm-ms 120")
    assert_match(%r{1/4 +500.0 ms +750.0 ms}, output)
  end
end

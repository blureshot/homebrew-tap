class TextReadabilityBurstinessLab < Formula
  desc "Readability, sentence-length burstiness and vocabulary statistics for text"
  homepage "https://github.com/blureshot/text-readability-burstiness-lab"
  url "https://github.com/blureshot/text-readability-burstiness-lab/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "187023483166d8936db28f524c127c302d167dfab44b951b2cebe8320cc3683d"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"text-lab").write_env_script libexec/"bin/text-lab.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    text = "The cat sat on the mat. It was a sunny day and the cat was very happy about it. Then it slept."
    output = pipe_output("#{bin}/text-lab -", text)
    assert_match "Words 22, sentences 3", output
    assert_match "Words 22, sentences 3", pipe_output(bin/"text-lab", text)
  end
end

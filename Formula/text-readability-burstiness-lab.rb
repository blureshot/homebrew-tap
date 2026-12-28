class TextReadabilityBurstinessLab < Formula
  desc "Readability, sentence-length burstiness and vocabulary statistics for text"
  homepage "https://github.com/blureshot/text-readability-burstiness-lab"
  url "https://github.com/blureshot/text-readability-burstiness-lab/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "0692db74a4eb9da1bd105a982a32b9dddb29573caad031a35005bf6907d83c75"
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
  end
end

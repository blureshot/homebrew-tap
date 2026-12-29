class AudioSizeLufsCalc < Formula
  desc "Audio file size (WAV, AIFF, FLAC, MP3, AAC) and LUFS headroom calculator"
  homepage "https://github.com/blureshot/audio-size-lufs-calc"
  url "https://github.com/blureshot/audio-size-lufs-calc/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "25d36912b41c277e57c38a81cb0179d9f832eaf6351971783a3d5aa0fb27f0a1"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"audio-calc").write_env_script libexec/"bin/audio-calc.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = shell_output("#{bin}/audio-calc fit 100 --kbps 320")
    assert_match "100 MB holds 41:40 of 320 kbps", output
    assert_match "YouTube", pipe_output(bin/"audio-calc", "size 60\nloudness -9.5 -0.3\n")
  end
end

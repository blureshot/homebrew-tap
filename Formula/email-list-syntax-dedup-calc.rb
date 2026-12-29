class EmailListSyntaxDedupCalc < Formula
  desc "Offline email list cleaner: syntax check, dedupe, role addresses, typo hints"
  homepage "https://github.com/blureshot/email-list-syntax-dedup-calc"
  url "https://github.com/blureshot/email-list-syntax-dedup-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "c5d09dbc4504a94724af0d1cf348dbf27fe77d018a12f15891eb7a560f8ede5f"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"email-dedup").write_env_script libexec/"bin/email-dedup.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = pipe_output("#{bin}/email-dedup - --fix-typos", "Jane <jane@example.com>, bob@gmial.com; bob@gmail.com\n")
    assert_match "checked 3, valid 2, invalid 0, duplicates 1", output
    assert_match "typo fixed: gmial.com -> gmail.com", output
    assert_match "bob@gmail.com", output
  end
end

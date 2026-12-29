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
    input = "Jane <jane@example.com>, bob@gmial.com; bob@gmail.com\n"
    assert_equal "email\njane@example.com\nbob@gmail.com\n", pipe_output("#{bin}/email-dedup - --fix-typos 2>/dev/null", input)
    report = pipe_output("#{bin}/email-dedup - --fix-typos 2>&1 >/dev/null", input)
    assert_match "checked 3, valid 2, invalid 0, duplicates 1", report
    assert_match "typo fixed: gmial.com -> gmail.com", report
  end
end

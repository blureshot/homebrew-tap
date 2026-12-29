class CageUeiFormatLint < Formula
  desc "Format checker for CAGE, SAM.gov UEI, DUNS and NAICS codes"
  homepage "https://github.com/blureshot/cage-uei-format-lint"
  url "https://github.com/blureshot/cage-uei-format-lint/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "197eda0d543dde0c5101f17df5054e81715a091fa7421908abfe0410d9810fb3"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"cage-lint").write_env_script libexec/"bin/cage-lint.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    assert_match "ok  CAGE \"1AB23\"", shell_output("#{bin}/cage-lint --value 1AB23")
    assert_match "contains the letter I or O", shell_output("#{bin}/cage-lint --value 5O9K1 --type cage", 1)
  end
end

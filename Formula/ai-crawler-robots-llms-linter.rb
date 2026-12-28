class AiCrawlerRobotsLlmsLinter < Formula
  desc "Offline robots.txt checker for AI crawlers and llms.txt linter"
  homepage "https://github.com/blureshot/ai-crawler-robots-llms-linter"
  url "https://github.com/blureshot/ai-crawler-robots-llms-linter/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "19857979a98aa7130b9f6ad0812a9cf4ccaeb1ccdb593bd9d6c91f689deea65e"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"ai-lint").write_env_script libexec/"bin/ai-lint.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    (testpath/"robots.txt").write "User-agent: GPTBot\nDisallow: /\n"
    output = shell_output("#{bin}/ai-lint robots #{testpath}/robots.txt --path /docs/")
    assert_match "BLOCKED", output
  end
end

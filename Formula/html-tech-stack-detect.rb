class HtmlTechStackDetect < Formula
  desc "Name a page's CMS, frameworks, analytics and CDN from saved HTML and headers"
  homepage "https://github.com/blureshot/html-tech-stack-detect"
  url "https://github.com/blureshot/html-tech-stack-detect/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "1c0fbe08cec6de2ac43d6671f3e31ff066f9af66f6c8f63882e6db3e5f253a7c"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"tech-detect").write_env_script libexec/"bin/tech-detect.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    page = "HTTP/1.1 200 OK\nServer: nginx/1.25.3\n\n" \
           "<meta name=\"generator\" content=\"WordPress 6.7.1\"><script src=\"https://js.stripe.com/v3/\"></script>\n"
    output = pipe_output("#{bin}/tech-detect -", page)
    assert_match(/CMS\s+WordPress 6\.7\.1\s+high/, output)
    assert_match "Nginx 1.25.3", output
    assert_match "Stripe", output
    assert_match "technology,category,version", pipe_output("#{bin}/tech-detect - --csv", page)
  end
end

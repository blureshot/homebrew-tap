class ForeclosureAuctionBidCalc < Formula
  desc "Maximum bid, break-even bid and ROI calculator for foreclosure auctions"
  homepage "https://github.com/blureshot/foreclosure-auction-bid-calc"
  url "https://github.com/blureshot/foreclosure-auction-bid-calc/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "221af25a212c633334211c5bb9f332265d0d74ea886a3a9106cc4a246fd623ef"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"auction-bid").write_env_script libexec/"bin/auction-bid.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = shell_output("#{bin}/auction-bid --arv 200000 --repairs 30000 --target fixed:20000 --taxes 0 --closing 0 --months 0 --selling 0 --transfer 0")
    assert_match(%r{Max bid +\$150,000}, output)
  end
end

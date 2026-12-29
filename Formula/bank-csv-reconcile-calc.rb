class BankCsvReconcileCalc < Formula
  desc "Offline bank statement CSV reconciliation: totals, running balance, duplicates"
  homepage "https://github.com/blureshot/bank-csv-reconcile-calc"
  url "https://github.com/blureshot/bank-csv-reconcile-calc/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "bdeea70236603fc99f0d51abcfdadd80922e6a7223a8afd321841fdfb50b500f"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"bank-reconcile").write_env_script libexec/"bin/bank-reconcile.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    csv = "Date,Description,Amount,Balance\n01/03/2026,Deposit,\"100,00\",\"1.100,00\"\n" \
          "05/03/2026,Fee,\"-10,50\",\"1.089,50\"\n"
    output = pipe_output("#{bin}/bank-reconcile -", csv)
    assert_match "Expected  1,089.50  = opening + credits - debits", output
    assert_match "Difference 0.00: totals balance", output
  end
end

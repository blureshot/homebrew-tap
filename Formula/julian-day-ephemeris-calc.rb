class JulianDayEphemerisCalc < Formula
  desc "Julian Day, sidereal time and solar position from a UTC date"
  homepage "https://github.com/blureshot/julian-day-ephemeris-calc"
  url "https://github.com/blureshot/julian-day-ephemeris-calc/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "e72b95cfd2a1126fe8aa61bd84fb312af19e879c094314f74d37fb2d8475e8cf"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"julian-day").write_env_script libexec/"bin/julian-day.js", PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    output = shell_output("#{bin}/julian-day 2000-01-01T12:00")
    assert_match "Julian Day (JD): 2451545.000000", output
  end
end

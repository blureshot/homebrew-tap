# blureshot/homebrew-tap

Homebrew formulae for small offline command line calculators and linters. Each tool is a Node.js script with no npm dependencies, MIT licensed, and also runs as a browser page.

```sh
brew tap blureshot/tap
brew install vps-nvme-bandwidth-calc
```

Or install one tool directly: `brew install blureshot/tap/<formula>`. Homebrew pulls in `node` if you do not have it.

## Formulae

| Formula | Command | What it does | Browser version | Related product |
|---|---|---|---|---|
| [vps-nvme-bandwidth-calc](https://github.com/blureshot/vps-nvme-bandwidth-calc) | `vps-calc` | Mbps, requests per second or page views to TB per month; vCPU, RAM and NVMe sizing for Nginx, Django, PostgreSQL, Redis and Docker; latency between Europe, the US and Latin America. Spanish by default, `--lang en` for English | [page](https://blureshot.github.io/vps-nvme-bandwidth-calc/) | [NodoVPS](https://nodovps.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [sms-segment-e164-calc](https://github.com/blureshot/sms-segment-e164-calc) | `sms-calc` | GSM-7 and UCS-2 segment counter, E.164 phone number check with country detection, OTP template lint | [page](https://blureshot.github.io/sms-segment-e164-calc/) | [SMSRec](https://smsrec.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [photo-print-crop-megapixel-calc](https://github.com/blureshot/photo-print-crop-megapixel-calc) | `photo-calc` | crop to a paper size, effective PPI, largest print at 300/240/150 PPI, scan DPI for old prints, viewing distance | [page](https://blureshot.github.io/photo-print-crop-megapixel-calc/) | [EraPic](https://erapic.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [ai-crawler-robots-llms-linter](https://github.com/blureshot/ai-crawler-robots-llms-linter) | `ai-lint` | robots.txt check for GPTBot, OAI-SearchBot, ClaudeBot, PerplexityBot, Google-Extended and CCBot (RFC 9309 matching), llms.txt structure lint | [page](https://blureshot.github.io/ai-crawler-robots-llms-linter/) | [Abygen](https://abygen.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [astro-aspect-angle-calc](https://github.com/blureshot/astro-aspect-angle-calc) | `aspect-calc` | ecliptic longitude, DMS and zodiac notation converter, aspects with editable orbs, applying or separating | [page](https://blureshot.github.io/astro-aspect-angle-calc/) | [NatalChat](https://natalchat.com/en/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [foreclosure-auction-bid-calc](https://github.com/blureshot/foreclosure-auction-bid-calc) | `auction-bid` | maximum bid for a target profit (share of ARV, ROI on cash in or a fixed amount), break-even bid, 70% rule, profit and ROI at bids around the maximum | [page](https://blureshot.github.io/foreclosure-auction-bid-calc/) | [CourtEquity](https://courtequity.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [local-seo-grid-radius-calc](https://github.com/blureshot/local-seo-grid-radius-calc) | `geo-grid` | evenly spaced grid of coordinates around a center point (2x2 to 25x25, km or miles, square or circle), CSV or GeoJSON | [page](https://blureshot.github.io/local-seo-grid-radius-calc/) | [EasyMapLeads](https://easymapleads.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [bpm-delay-reverb-calc](https://github.com/blureshot/bpm-delay-reverb-calc) | `bpm-ms` | BPM to delay times in ms (straight, dotted, triplet), LFO rates in Hz, reverb pre-delay and decay, delays in samples, BPM from a delay time | [page](https://blureshot.github.io/bpm-delay-reverb-calc/) | [WavStock](https://wavstock.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [vps-cost-per-spec-compare](https://github.com/blureshot/vps-cost-per-spec-compare) | `vps-compare` | VPS and server plans from a CSV priced per month, per vCPU, per GB of RAM, per 100 GB of disk and per TB of traffic, first year with setup fee; text, Markdown, CSV or JSON | [page](https://blureshot.github.io/vps-cost-per-spec-compare/) | [Valebyte](https://valebyte.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [photo-scan-dpi-print-calc](https://github.com/blureshot/photo-scan-dpi-print-calc) | `scan-dpi` | scan DPI for prints, film and instant photos: pixels, print size at 300/240/150 PPI, TIFF and JPEG size, DPI needed for a target print | [page](https://blureshot.github.io/photo-scan-dpi-print-calc/) | [EraPic](https://erapic.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [audio-size-lufs-calc](https://github.com/blureshot/audio-size-lufs-calc) | `audio-calc` | WAV, AIFF, FLAC and MP3/AAC file size for a duration, how much audio fits in a size, gain and limiting to reach YouTube, Spotify, Apple Podcasts, EBU R128 and ATSC A/85 loudness | [page](https://blureshot.github.io/audio-size-lufs-calc/) | [WavStock](https://wavstock.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [julian-day-ephemeris-calc](https://github.com/blureshot/julian-day-ephemeris-calc) | `julian-day` | Julian Day and MJD from a UTC date and back, Greenwich and local sidereal time, Sun right ascension, declination and altitude (Meeus formulas) | [page](https://blureshot.github.io/julian-day-ephemeris-calc/) | [NatalChat](https://natalchat.com/en/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [text-readability-burstiness-lab](https://github.com/blureshot/text-readability-burstiness-lab) | `text-lab` | Flesch Reading Ease, Flesch-Kincaid Grade, sentence-length spread and burstiness, TTR and MATTR, repeated phrases; style statistics, not an AI detector | [page](https://blureshot.github.io/text-readability-burstiness-lab/) | [aintAI](https://aintai.io/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [osha-trir-dart-rate-calc](https://github.com/blureshot/osha-trir-dart-rate-calc) | `osha-rate` | TRIR, DART, LTIR and Severity Rate from OSHA 300A cases and hours (cases x 200,000 / hours), hours estimated from employees, comparison with BLS industry averages, largest case count for a target TRIR | [page](https://blureshot.github.io/osha-trir-dart-rate-calc/) | [OSHAVerify](https://oshaverify.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [fmcsa-hos-compliance-calc](https://github.com/blureshot/fmcsa-hos-compliance-calc) | `hos-calc` | FMCSA Hours of Service for property-carrying drivers: 11-hour driving limit, 14-hour window, 30-minute break, 60/7 and 70/8, 34-hour restart, adverse conditions; hours left and next mandatory stop | [page](https://blureshot.github.io/fmcsa-hos-compliance-calc/) | [USDOTRadar](https://usdotradar.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [cage-uei-format-lint](https://github.com/blureshot/cage-uei-format-lint) | `cage-lint` | format check for CAGE (5), SAM.gov UEI (12, no I or O), DUNS (9) and NAICS (6) codes, CSV batch lint with duplicate detection | [page](https://blureshot.github.io/cage-uei-format-lint/) | [CAGELookup](https://cagelookup.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [building-permit-fee-scope-calc](https://github.com/blureshot/building-permit-fee-scope-calc) | `permit-calc` | building permit fee from valuation or area x cost per sq ft, plan review, trade permits, review time and inspection checklist; the fee schedule is an editable example, not a city tariff | [page](https://blureshot.github.io/building-permit-fee-scope-calc/) | [SubPermits](https://subpermits.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [css-paged-media-print-calc](https://github.com/blureshot/css-paged-media-print-calc) | `print-calc` | CSS `@page` sizes (A3 to A6, Letter, Legal, Tabloid, custom), margins, bleed, content box, mm / in / pt / px and device pixels at 96 to 300 DPI, ready `@page` CSS | [page](https://blureshot.github.io/css-paged-media-print-calc/) | [PDFGeny](https://pdfgeny.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [http-security-headers-grader](https://github.com/blureshot/http-security-headers-grader) | `sec-headers` | grades pasted response headers A to F: HSTS, CSP, X-Content-Type-Options, X-Frame-Options, Referrer-Policy, Permissions-Policy, COOP, with fixes; `--fail-under` for CI; makes no requests | [page](https://blureshot.github.io/http-security-headers-grader/) | [Secably](https://secably.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [tld-domain-list-stats-calc](https://github.com/blureshot/tld-domain-list-stats-calc) | `tld-stats` | cleans a list of domains, URLs or emails, removes duplicates, finds the registrable domain (eTLD+1) and subdomains, groups by TLD, CSV export | [page](https://blureshot.github.io/tld-domain-list-stats-calc/) | [WebTrackly](https://webtrackly.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [us-npi-luhn-taxonomy-calc](https://github.com/blureshot/us-npi-luhn-taxonomy-calc) | `npi-calc` | US NPI format check: 10 digits, Luhn check digit with the 80840 prefix and its steps, check digit for 9 digits, CSV batch check with duplicates, Type 1 / Type 2 and taxonomy code format | [page](https://blureshot.github.io/us-npi-luhn-taxonomy-calc/) | [NPIPulse](https://npipulse.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [spf-dmarc-txt-record-calc](https://github.com/blureshot/spf-dmarc-txt-record-calc) | `dmarc-calc` | SPF and DMARC TXT record builder and checker: counts DNS lookups against the limit of 10, validates ip4/ip6 and DMARC tags (v, p, sp, pct, rua), splits long TXT values into 255-byte strings; makes no DNS queries | [page](https://blureshot.github.io/spf-dmarc-txt-record-calc/) | [Bulko](https://bulko.io/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [email-list-syntax-dedup-calc](https://github.com/blureshot/email-list-syntax-dedup-calc) | `email-dedup` | offline email list cleaner: syntax check, duplicates after trimming and lowercasing, role addresses (info@, admin@, support@), domain typo hints (gmial.com to gmail.com), clean CSV; no SMTP | [page](https://blureshot.github.io/email-list-syntax-dedup-calc/) | [VeriBulk](https://veribulk.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [bank-csv-reconcile-calc](https://github.com/blureshot/bank-csv-reconcile-calc) | `bank-reconcile` | bank statement CSV reconciliation: DD/MM vs MM/DD dates, decimal comma or point, opening + credits - debits = closing, running balance check, duplicate transactions, normalized CSV | [page](https://blureshot.github.io/bank-csv-reconcile-calc/) | [BiizTools](https://biiztools.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [uptime-sla-downtime-calc](https://github.com/blureshot/uptime-sla-downtime-calc) | `sla-calc` | allowed downtime per day, week, month, quarter and year for an SLA, uptime from downtime, composite SLA in series or parallel, uptime, MTTR, MTBF and error budget from an incident log with overlaps merged | [page](https://blureshot.github.io/uptime-sla-downtime-calc/) | [Uppinger](https://uppinger.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [cidr-ip-range-calc](https://github.com/blureshot/cidr-ip-range-calc) | `cidr-calc` | IPv4 and IPv6 subnet details (network, broadcast, hosts, netmask, wildcard, type), range to CIDR list, merge and dedupe IP lists with exclusions, contains, split; no DNS, no scanning | [page](https://blureshot.github.io/cidr-ip-range-calc/) | [ScanSearch](https://scansearch.net/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [html-tech-stack-detect](https://github.com/blureshot/html-tech-stack-detect) | `tech-detect` | names the CMS, ecommerce platform, JS frameworks, analytics and ad tags, chat widgets, payments, CDN, server and hosting from saved HTML and headers (`curl -si`), with versions and evidence; fetches nothing | [page](https://blureshot.github.io/html-tech-stack-detect/) | [Zondex](https://zondex.io/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [server-bandwidth-raid-calc](https://github.com/blureshot/server-bandwidth-raid-calc) | `bw-raid-calc` | port speed or Mbps to TB per month and back, 95th percentile billing from 5-minute samples with commit and overage, RAID 0/1/5/6/10 usable space, fault tolerance and write penalty | [page](https://blureshot.github.io/server-bandwidth-raid-calc/) | [Valebyte](https://valebyte.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [foreclosure-surplus-funds-calc](https://github.com/blureshot/foreclosure-surplus-funds-calc) | `surplus-calc` | foreclosure and sheriff sale proceeds waterfall by lien position (pro rata for equal positions, per diem interest), surplus funds left for the former owner, break-even sale price and the bid needed to clear each lien | [page](https://blureshot.github.io/foreclosure-surplus-funds-calc/) | [CourtEquity](https://courtequity.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |
| [lead-csv-radius-filter](https://github.com/blureshot/lead-csv-radius-filter) | `radius-filter` | keeps the rows of a lead CSV within a radius of a point (m, km, mi, ft), adds distance and bearing, nearest first, drops near-duplicate businesses, `--limit` for the N nearest | [page](https://blureshot.github.io/lead-csv-radius-filter/) | [EasyMapLeads](https://easymapleads.com/?utm_source=homebrew&utm_campaign=homebrew-tap) |

## Examples

```sh
$ vps-calc transfer --mbps 100 --util 30 --lang en
9.72 TB per month (30 days) (8.84 TiB), average Mbps: 30

$ sms-calc segments "Your code is 123456"
GSM-7: 19 characters, 19 septets
1 segment (160 per segment), 141 left in the last one

$ photo-calc need 4x6in
4 x 6 in at 300 PPI: 1200 x 1800 px, 2.2 MP

$ aspect-calc pair 10 100
Separation 90°00'00" (90.0000)  Midpoint 25°00'00" Taurus
Aspect: square 90°, off by 0°00' of 7° orb

$ ai-lint robots robots.txt --path /docs/

$ auction-bid --arv 200000 --repairs 30000 --target fixed:20000 --taxes 0 --closing 0 --months 0 --selling 0 --transfer 0
ARV $200,000, repairs $30,000, target $20,000 profit
Max bid          $150,000

$ bpm-ms 120 | sed -n 6p
1/4      500.0 ms      750.0 ms      333.3 ms

$ geo-grid 40.7128,-74.0060 --size 5 --radius 2 --format csv > grid.csv

$ vps-compare plans.csv --sort perGbRam --format md

$ scan-dpi 4x6 --dpi 600 | sed -n 3p
Pixels: 2,400 x 3,600 (8.6 MP)

$ audio-calc fit 100 --kbps 320
100 MB holds 41:40 of 320 kbps

$ julian-day 2000-01-01T12:00 | sed -n 3p
Julian Day (JD): 2451545.000000

$ text-lab draft.txt --md > report.md

$ osha-rate --recordable 6 --hours 400000 | sed -n 2p
TRIR 3.00  DART 0.00  LTIR 0.00  Severity 0.00

$ hos-calc --drive 6 --window 8.5 --since-break 6 --days 8,9,7,10,8,9,7 | tail -2
Can still drive today: 3h 30m (limited by cycle)
Next mandatory stop in: 2h 00m (break)

$ cage-lint vendors.csv --quiet

$ permit-calc --area 2000 --cost 150 --trades electrical,plumbing,mechanical | tail -2
  Estimated total                        $4,523.15
Review 15 business days + 12 inspections x 2 = 39 business days (not counting construction or resubmittals)

$ print-calc --size A4 --margin "20mm 15mm" --bleed 3mm | sed -n 3p
Content:  180 x 257 mm (margins 20 / 15 / 20 / 15 mm)

$ curl -sI https://example.com | sec-headers --fail-under B

$ tld-stats urls.txt --summary-csv > tld_summary.csv

$ npi-calc 1234567890 | head -1
1234567890  invalid: check digit should be 3, got 0

$ dmarc-calc spf "v=spf1 mx include:_spf.example.net ip4:192.0.2.0/24 ~all" --nested _spf.example.net=3 | head -1
Lookups: 5 of 10 (2 in this record + 3 nested), 56 bytes

$ echo 'Jane <jane@example.com>, bob@gmial.com; bob@gmail.com' | email-dedup - --fix-typos | head -1
checked 3, valid 2, invalid 0, duplicates 1, role 0, possible typos 1, kept 2

$ bank-reconcile statement.csv --opening 1,000.00 --closing 2,917.36

$ sla-calc sla 99.9 | sed -n 2p
99.9%  3      1m 26s   10m 5s    43m 50s    2h 11m 29s   8h 45m 57s

$ cidr-calc range 10.0.0.5 10.0.0.11
10.0.0.5/32
10.0.0.6/31
10.0.0.8/30

$ curl -siL https://example.com/ | tech-detect - --csv > stack.csv

$ bw-raid-calc raid 5 4x8TB | sed -n 2p
Usable     24 TB (21.83 TiB), 75% of raw 32 TB

$ printf 'Bank,1,600\nHOA,2,300\n' | surplus-calc - --sale 1000 | tail -2
Surplus funds   $100.00 (excess proceeds the former owner can claim)
Break-even sale $900.00 pays every claim in full

$ radius-filter leads.csv --center 40.7178,-74.0431 --radius 5mi --dedupe 50m > nearby.csv
```

Run `<command> --help` for every option.

## How the formulae are built

Each formula downloads a tagged release tarball (`v1.0.0`, `v1.1.0` or `v1.2.0`) from the tool's own repository, checks its sha256, copies the files to `libexec` and puts a wrapper in `bin` that runs the script with Homebrew's `node`. Nothing is fetched at run time.

CI (`.github/workflows/ci.yml`) checks Ruby syntax, downloads every tarball and compares its sha256, then runs `brew install` and `brew test` for each formula on Linux and `--help` of every command on Intel macOS.

## License

Formulae: MIT. Each tool keeps its own license (MIT) in its repository.

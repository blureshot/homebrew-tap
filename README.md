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
```

Run `<command> --help` for every option.

## How the formulae are built

Each formula downloads the `v1.0.0` source tarball from the tool's own repository, checks its sha256, copies the files to `libexec` and puts a wrapper in `bin` that runs the script with Homebrew's `node`. Nothing is fetched at run time.

CI (`.github/workflows/ci.yml`) checks Ruby syntax, downloads every tarball and compares its sha256, then runs `brew install` and `brew test` for each formula on macOS.

## License

Formulae: MIT. Each tool keeps its own license (MIT) in its repository.

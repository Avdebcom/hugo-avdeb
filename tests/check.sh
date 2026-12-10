#!/usr/bin/env bash
# Builds exampleSite against the live AVDEB API and checks the output.
#   tests/check.sh            (uses `hugo` on PATH)
set -euo pipefail
cd "$(dirname "$0")/../exampleSite"
out=$(mktemp -d)
log=$(hugo --gc --cleanDestinationDir -d "$out" 2>&1) || { echo "$log"; exit 1; }
echo "$log" | grep -E 'WARN|ERROR' || true
fail=0
check() { if grep -qE -- "$2" "$out/$1"; then echo "ok   $3"; else echo "FAIL $3"; fail=1; fi; }
count() { local n; n=$(grep -oE -- "$2" "$out/$1" | wc -l); if [ "$n" -ge "$3" ]; then echo "ok   $4 ($n)"; else echo "FAIL $4 ($n < $3)"; fail=1; fi; }
g=posts/gift-guide/index.html
t=posts/every-option/index.html

check $g 'class="avdeb avdeb--carousel avdeb--elevated not-prose"' "carousel shortcode"
check $g 'data-avdeb-carousel' "carousel data attribute"
check $g '<h2 class="avdeb__heading">Coffee stickers we love</h2>' "heading"
check $g 'avdeb--single avdeb--hero' "single product (hero)"
check $g 'avdeb-badge--pick">Editor&#39;s pick<' "badge"
check $g 'avdeb--spotlight avdeb--outline' "spotlight + card style"
check $g '--_avdeb-accent:#7c3aed' "accent colour"
check $g 'class="avdeb avdeb--list' "list layout"
check $g 'href="https://avdeb.com/category/stickers/\?ref=YOURCODE"' "view all / button link with ref"
check $g 'rel="sponsored noopener"' "sponsored rel"
check $g 'avdeb__disclosure' "disclosure"
check $g '<link rel="stylesheet" href="/avdeb/avdeb\.min\.[0-9a-f]+\.css"' "stylesheet"
check $g '<script src="/avdeb/avdeb\.min\.[0-9a-f]+\.js"' "carousel script"
check $t '<!-- AVDEB Button: not an avdeb.com link -->' "off-site button refused"
count $g 'class="avdeb-card__title"' 15 "product cards"
count $g 'href="https://avdeb.com/store/[^"]*\?ref=YOURCODE"' 15 "product links carry the referral code"
check $t 'avdeb--grid avdeb--minimal' "grid + minimal"
check $t 'data-theme="dark"' "theme"
check $t '--_avdeb-cols:4;--_avdeb-radius:4px;--_avdeb-ratio:4 / 5' "columns, radius, ratio"
check $t 'target="_blank"' "new tab"
check $t '<h3 class="avdeb__heading">' "heading level"
check $t 'avdeb-card__cta-label">Shop<' "button text"
check $t 'avdeb--single avdeb--horizontal' "positional product handle"
check $t 'avdeb--single avdeb--card' "card variant"
check $t 'Meet the creators' "positional button"
count $t 'class="avdeb-card__title"' 10 "type, newest and product cards"
check index.html 'aria-label="From a template partial"' "products partial"
check index.html '<li><a href="https://avdeb.com/store/[^"]*\?ref=YOURCODE" rel="sponsored noopener">' "cards partial"
check index.html 'avdeb-btn--solid' "button partial"
rm -rf "$out"
exit $fail

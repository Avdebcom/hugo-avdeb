# AVDEB Products for Hugo

Show [AVDEB](https://avdeb.com/developers/hugo/) products on your Hugo site (a creator's shop, a category, a search or a single product) with **your affiliate referral code on every link**.

![A Hugo Markdown post with avdeb-products and avdeb-product shortcodes, next to the built page showing a product carousel](https://raw.githubusercontent.com/Avdebcom/hugo-avdeb/main/.github/screenshot.jpg)

- **Shortcodes:** `{{< avdeb-products url="https://avdeb.com/category/stickers/" layout="carousel" >}}` in any Markdown page.
- **Partials:** the same embeds in your templates, or `avdeb/cards.html` to loop over products with your own markup.
- **Four layouts:** grid, carousel (scroll-snap with keyboard and arrow buttons), list ("shop the post") and spotlight. Single products render as a horizontal card, a hero or a compact card, with your own badge and note.
- **Fits your design:** container queries let embeds adapt to the column they sit in. Choose inherit, light, dark or system theme, plus card style, accent colour, radius and image shape. Styles use `:where()` (zero specificity), so your CSS always wins, and `--avdeb-*` custom properties restyle everything.
- **Built at build time:** products are fetched when Hugo builds and saved in Hugo's file cache. Pages stay fully static: no client-side API calls, iframes, cookies or tracking. The stylesheet (fingerprinted) and the small carousel script load only on pages that show products.
- **Honest links:** referral links get `rel="sponsored"`, and an optional affiliate disclosure appears under embeds that carry a code.
- **Translatable:** every visible string is in `i18n/en.toml`, and prices are formatted for your site's language.

## Requirements

Hugo 0.146.0 or later (standard or extended). Hugo Modules need Go installed; or use it as a theme folder (see below).

## Installation

Add the module to your site configuration (`hugo.toml`):

```toml
[module]
  [[module.imports]]
    path = "github.com/Avdebcom/hugo-avdeb"

[params.avdeb]
  refCode = "YOURCODE"
```

If your site isn't a Hugo Module yet, run `hugo mod init github.com/you/your-site` first. Then:

```sh
hugo mod get github.com/Avdebcom/hugo-avdeb
```

**Without Go:** clone the repository into `themes/hugo-avdeb` and add it next to your theme: `theme = ["hugo-avdeb", "your-theme"]`.

**Optional:** a secret key from the partner dashboard lets embeds show up to 48 products (12 without), and links carry your code automatically. Keep it out of your config file: set it as an environment variable where you build (Netlify, Cloudflare Pages, GitHub Actions secrets…):

```sh
HUGO_AVDEB_SECRET_KEY=avdeb_sk_…
```

Hugo only lets templates read environment variables starting with `HUGO_`, so the name matters. `HUGO_AVDEB_REF_CODE` works too if you'd rather not put the code in `hugo.toml`.

### Become an AVDEB affiliate

Free to join: 5% commission, 30-day cookie, monthly PayPal payouts in USD ($50 minimum), open worldwide.
Apply at [avdeb.com/affiliate/apply](https://avdeb.com/affiliate/apply/). After approval, copy your referral code (or create a secret key) in the [partner dashboard](https://avdeb.com/affiliate/dashboard/developers/).

## Shortcodes

```markdown
{{< avdeb-products url="https://avdeb.com/creators/cleo/" layout="carousel" limit="8" heading="From my shop" >}}
{{< avdeb-products tag="stickers" layout="grid" columns="4" >}}
{{< avdeb-products q="keychain" layout="list" limit="3" >}}
{{< avdeb-product url="https://avdeb.com/store/custom-qr-code-keychain/" variant="hero" badge="Editor's pick" note="I use it every day." >}}
{{< avdeb-button href="/creators/cleo/" label="Visit my shop" variant="outline" align="center" >}}
```

Short forms take one positional value: `{{< avdeb-products "https://avdeb.com/category/stickers/" >}}`, `{{< avdeb-product "custom-qr-code-keychain" >}}`, `{{< avdeb-button "/creators/" "Meet the creators" >}}`.

`url` takes a creator, category or product link (detected automatically) or search words.

| `avdeb-products` | |
| --- | --- |
| `url` | AVDEB link or search words. Or use `creator`, `tag`, `type` or `q` directly |
| `limit` | Number of products (default 6, up to 12, or 48 with a secret key) |
| `layout` | `grid`, `carousel`, `list`, `spotlight` |
| `columns` | 1–6 (narrow columns get fewer automatically) |
| `heading`, `intro` | Title and text above the products. `level` sets the heading level (default 2) |
| `view-all` | `false` hides the "View all" link on creator and category embeds |
| `card-style` | `elevated`, `outline`, `minimal` |
| `theme` | `site` (inherit your colours and fonts), `light`, `dark`, `auto` |
| `accent` | Hex colour for buttons and highlights |
| `radius` | Corner radius in px (0–32) |
| `ratio` | Image shape: `square`, `portrait`, `landscape` |
| `button-text` | Text on the card button |
| `hide-price`, `hide-creator`, `new-tab` | `true` / `false` |

`avdeb-product` takes `url` (or `product`): a product link or handle, and `variant` (`horizontal`, `hero`, `card`), `badge`, `note`, plus the display options. `avdeb-button` takes `href` (an avdeb.com link or path), `label`, `variant` (`solid`, `outline`, `link`) and `align` (`start`, `center`, `end`).

Parameter names are forgiving: `card-style`, `card_style` and `cardStyle` all work.

## In templates

```go-html-template
{{ partial "avdeb/products.html" (dict "tag" "stickers" "layout" "carousel" "limit" 8) }}
{{ partial "avdeb/product.html" (dict "url" "https://avdeb.com/store/custom-qr-code-keychain/" "variant" "hero") }}
{{ partial "avdeb/button.html" (dict "href" "/creators/cleo/" "label" "Visit my shop") }}
```

Your own markup:

```go-html-template
<ul>
  {{ range partial "avdeb/cards.html" (dict "tag" "stickers" "limit" 4) }}
    <li><a href="{{ .href }}" rel="{{ .rel }}"><img src="{{ .image }}" alt=""> {{ .title }} — {{ .price }}</a></li>
  {{ end }}
</ul>
```

Each card has `href` (with your referral code), `rel`, `target`, `title`, `image`, `width`, `height`, `price`, `compareAt`, `discount`, `isNew`, `creator` and `handle`. `partial "avdeb/data.html" (dict "params" (dict …) "kind" "products")` also returns `products` (raw), `viewAll`, `disclosure` and `ref`.

## Configuration

Everything goes under `[params.avdeb]`; every shortcode parameter overrides it.

| Option | Default | |
| --- | --- | --- |
| `refCode` | `HUGO_AVDEB_REF_CODE` | Your referral code, added as `?ref=` to every link |
| `layout` | `"grid"` | `grid`, `carousel`, `list`, `spotlight` |
| `columns` | `3` | 1–6 |
| `cardStyle` | `"elevated"` | `elevated`, `outline`, `minimal` |
| `theme` | `"site"` | `site`, `light`, `dark`, `auto` |
| `accentColor` | AVDEB green | Hex colour |
| `radius` | `16` | Corner radius in px (0–32) |
| `imageRatio` | `"square"` | `square`, `portrait`, `landscape` |
| `ctaLabel` | `"View product"` | Button text on cards |
| `showPrice`, `showCreator`, `showBadges` | `true` | Card details |
| `newTab` | `false` | Open product links in a new tab |
| `showDisclosure` | `true` | Affiliate disclosure under embeds that carry a code |
| `disclosureText` | "As an AVDEB affiliate, I earn a commission from qualifying purchases." | |
| `cacheMinutes` | `360` | How long a fetched answer is reused between builds (5–10080) |
| `assets` | `"auto"` | `auto` adds the stylesheet (and the script for carousels) next to embeds. `head`: you add `{{ partial "avdeb/head.html" . }}` to your `<head>` instead (it loads them on pages that use the shortcodes or have `avdeb: true` in their front matter). `none`: load them yourself from `assets/avdeb/` |

To translate or reword the labels ("View all", "New", the disclosure…), copy the keys from [`i18n/en.toml`](i18n/en.toml) into your site's `i18n/<language>.toml`.

## Styling

Every rule is `:where()`-wrapped, so your CSS wins. Set tokens in your stylesheet:

```css
.avdeb {
	--avdeb-accent: #7c3aed;
	--avdeb-radius: 4px;
	--avdeb-card-bg: #fff;
	--avdeb-font-title: Georgia, serif;
}
```

Tokens: `--avdeb-accent`, `--avdeb-accent-contrast`, `--avdeb-surface`, `--avdeb-card-bg`, `--avdeb-card-pad`, `--avdeb-border`, `--avdeb-muted`,
`--avdeb-badge-bg`, `--avdeb-badge-text`, `--avdeb-shadow`, `--avdeb-shadow-hover`, `--avdeb-radius`, `--avdeb-ratio`, `--avdeb-gap`, `--avdeb-pad`,
`--avdeb-font-title`, `--avdeb-heading-size`, `--avdeb-title-size`, `--avdeb-price-size`, `--avdeb-btn-bg`, `--avdeb-btn-color`, `--avdeb-btn-shadow`.

The markup uses stable BEM classes (`.avdeb`, `.avdeb--{layout}`, `.avdeb-card`, `.avdeb-card__title`, `.avdeb-card__price`, `.avdeb-btn`…). Embeds also carry `not-prose`, so Tailwind Typography leaves them alone. To change the markup itself, copy `layouts/_partials/avdeb/embed.html` into your site's `layouts/_partials/avdeb/` and edit it.

## How it works

- Embeds call `https://api.avdeb.com/v1/catalog/products` with `resources.GetRemote` while Hugo builds. With a secret key, requests send `Authorization: Bearer avdeb_sk_…` and the API returns links that already carry your code; without one, `?ref=` is added to every link.
- Answers are kept in Hugo's `getresource` file cache. A query is fetched again once `cacheMinutes` have passed, so `hugo server` and repeated local builds don't hit the API every time. On CI the cache usually starts empty, so each deploy has fresh prices: rebuild your site regularly (a daily scheduled build is plenty) to keep them current.
- If AVDEB can't be reached, the previous answer from the cache is used. If there is none, the embed is left out (an HTML comment marks the spot), the build log shows a warning, and the build still succeeds.
- All product data is validated before rendering: only `https://avdeb.com` links and `https://` images get through, and Go's `html/template` escapes every value.

## Development

```sh
cd exampleSite && hugo server   # example site using the module from this repository
tests/check.sh                  # build exampleSite against the live API and check the output
```

## Support

Issues and ideas: [github.com/Avdebcom/hugo-avdeb/issues](https://github.com/Avdebcom/hugo-avdeb/issues). More integrations: [avdeb.com/developers](https://avdeb.com/developers/).

## License

MIT © AVDEB

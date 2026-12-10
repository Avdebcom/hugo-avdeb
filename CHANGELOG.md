# Changelog

## 1.0.0 — 2026-12-10

- `avdeb-products`, `avdeb-product` and `avdeb-button` shortcodes.
- `avdeb/products.html`, `avdeb/product.html`, `avdeb/button.html`, `avdeb/cards.html` and `avdeb/data.html` partials for templates.
- Grid, carousel, list and spotlight layouts; horizontal, hero and card single products.
- Products fetched at build time with `resources.GetRemote`, cached between builds, with the previous answer as a fallback.
- Optional secret key from `HUGO_AVDEB_SECRET_KEY`; referral code from `params.avdeb.refCode` or `HUGO_AVDEB_REF_CODE`.
- Fingerprinted stylesheet and carousel script, added next to embeds or in `<head>` with `avdeb/head.html`.
- Translatable labels in `i18n/en.toml`; prices formatted for the site language.

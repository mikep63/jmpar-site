# jmpar.com

Support and privacy pages for the jmpar apps (iOS and Mac), served by GitHub Pages at https://jmpar.com.
Plain HTML and one shared `style.css`; no build step and no third-party scripts, fonts or CDNs.

## Pages

| URL | File | Used for |
|---|---|---|
| https://jmpar.com/ | `index.html` | App list |
| https://jmpar.com/radio-spectrum/ | `radio-spectrum/index.html` | App Store Support URL |
| https://jmpar.com/radio-spectrum/privacy/ | `radio-spectrum/privacy/index.html` | App Store Privacy Policy URL |
| https://jmpar.com/wk1-converter/ | `wk1-converter/index.html` | Mac app support page |
| https://jmpar.com/wk1-converter/privacy/ | `wk1-converter/privacy/index.html` | Mac app privacy policy |
| https://jmpar.com/astrotonight/ | `astrotonight/index.html` | DeepSky Tonight App Store Support URL |
| https://jmpar.com/astrotonight/privacy/ | `astrotonight/privacy/index.html` | DeepSky Tonight App Store Privacy Policy URL |
| https://jmpar.com/astrotonight/catalog-data/ | `astrotonight/catalog-data/index.html` | DeepSky Tonight catalogue credits and CC BY-SA modifications |
| https://jmpar.com/baseball-register/ | `baseball-register/index.html` | Baseball Register App Store Support URL |
| https://jmpar.com/baseball-register/privacy/ | `baseball-register/privacy/index.html` | Baseball Register App Store Privacy Policy URL |
| https://jmpar.com/dxdial/ | `dxdial/index.html` | DXDial App Store Support URL |
| https://jmpar.com/dxdial/privacy/ | `dxdial/privacy/index.html` | DXDial App Store Privacy Policy URL |

Add each new app as `<app>/index.html` and `<app>/privacy/index.html`, plus a card on the home page.
A privacy page must match what the app actually does, so update it if an app starts using the
network, location, analytics or stored data.

## Hosting

- **Cloudflare Pages** publishes this (private) repository: project `jmpar-site`, production branch
  `main`, build command `sh build.sh`, build output directory `dist`. `build.sh` copies everything
  except Markdown, `LICENSE`, `CNAME` and itself, so notes like this one are not published.
  `_headers` sets the response headers.
- Custom domains on the Pages project: `jmpar.com` and `www.jmpar.com`. Cloudflare creates their DNS
  records when they are added (the old GitHub Pages `A`, `AAAA` and `www` `CNAME` records must be
  deleted first).
- The app websites are their own Pages projects, from their own private repositories:
  `deepsky.jmpar.com` (astrotonight-web), `baseball.jmpar.com` (baseball-records, output `docs`),
  `dxdial.jmpar.com` (dxdial, output `docs`).
- Their old GitHub Pages addresses (`mikep63.github.io/astrotonight-web/`, `/baseball-records/`,
  `/dxdial/`) are served by the public `mikep63.github.io` repository, which forwards each to its
  new address and carries the reader's saved settings, logbook and favorites across.
- Domain registered at Cloudflare. Email: Cloudflare Email Routing forwards support@jmpar.com to a
  personal inbox.
- Until 2026-12 this site was on GitHub Pages from a public repository (`CNAME` is left from then).

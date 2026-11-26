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

- Repo must be public (GitHub Free only serves Pages from public repos).
- Settings → Pages: deploy from branch `main`, folder `/ (root)`. Custom domain `jmpar.com`
  (the `CNAME` file sets it), Enforce HTTPS on.
- Domain registered at Cloudflare. DNS records, all set to **DNS only** (grey cloud):
  - `A` `jmpar.com` → 185.199.108.153, 185.199.109.153, 185.199.110.153, 185.199.111.153
  - `AAAA` `jmpar.com` → 2606:50c0:8000::153, 2606:50c0:8001::153, 2606:50c0:8002::153, 2606:50c0:8003::153
  - `CNAME` `www` → `mikep63.github.io`
- Domain verified under GitHub profile Settings → Pages, so no one else can claim it.
- Email: Cloudflare Email Routing forwards support@jmpar.com to a personal inbox.

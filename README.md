# etherpad

Reconstructed and refreshed source repository for `sharmasecureservicesusa/etherpad`.

Based on upstream `etherpad/etherpad:3.3.31` with the Etherpad 3-compatible plugin set carried forward from `sharmasecureservicesusa/etherpad:1.0.4`.

Note: `ep_kotocoop_image_upload` (crashes on Alpine musl `sharp-wasm32`; superseded by `ep_image_upload`) and `ep_mypads` (legacy hook blocks Etherpad 3.x HTTP server startup) were excluded after live runtime validation.

## Build & Verify

```bash
docker build -t sharmasecureservicesusa/etherpad:2026.12.25 .
docker run --rm -d --name etherpad -p 9001:9001 sharmasecureservicesusa/etherpad:2026.12.25
curl -fsS http://127.0.0.1:9001/health
docker rm -f etherpad
```

# Our Apartment

Independent shared-apartment app hosted on Cloudflare Workers.

## Services

- Cloudflare Worker: application and API
- Cloudflare D1: apartment records
- Cloudflare R2: private receipt uploads
- Cloudflare Access: verified-email sign-in and resident allowlist

The production deployment is built from this repository. ChatGPT Sites is not required.

## Deploy

```bash
npm install
npm run db:migrate
npm run deploy
```

Configure Cloudflare Access on the Worker URL and allow only the residents who should be able to sign in.

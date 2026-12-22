# Next.js on Scalix Run

Zero-Dockerfile Node.js deployment. Scalix Build detects `package.json`, runs `npm ci && npm run build`, and starts on `0.0.0.0:$PORT`.

```bash
scalix-cloud deploy .
```

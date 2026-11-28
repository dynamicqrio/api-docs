<p>
  <a href="https://dynamicqr.io/docs/api">
    <img src="https://dynamicqr.io/images/logo/brand.png" alt="DynamicQR" height="40" />
  </a>
</p>

# DynamicQR REST API v1 Documentation & OpenAPI 3.1

Official machine-readable **OpenAPI 3.1 specification**, **Postman / Insomnia / Bruno collection**, and runnable examples for the [DynamicQR](https://dynamicqr.io) REST API (`https://dynamicqr.io/api/v1`).

[![Live Docs](https://img.shields.io/badge/Live%20Docs-dynamicqr.io%2Fdocs%2Fapi-465fff?style=flat-square)](https://dynamicqr.io/docs/api)
[![OpenAPI 3.1](https://img.shields.io/badge/OpenAPI-3.1.0-027a48?style=flat-square)](https://dynamicqr.io/openapi.json)
[![MCP Server](https://img.shields.io/badge/MCP%20Server-dynamicqr--mcp-7c3aed?style=flat-square)](https://github.com/dynamicqrio/dynamicqr-mcp)

## What Is Included

- [`openapi.json`](./openapi.json): Complete OpenAPI 3.1.0 schema covering all 25+ `/api/v1` endpoints (always live at `https://dynamicqr.io/openapi.json` with CORS enabled).
- [`postman/DynamicQR.postman_collection.json`](./postman/DynamicQR.postman_collection.json): Import directly into Postman, Insomnia, or Bruno.
- [`examples/quickstart.sh`](./examples/quickstart.sh): End-to-end cURL workflow (create QR code with smart redirects, download SVG/PNG, generate PDF print sheet, enable client report, export CSV stats).
- [`examples/webhooks-verify.ts`](./examples/webhooks-verify.ts): Constant-time HMAC-SHA256 signature verification for `qr.scanned` webhooks.

## Authentication

Generate a personal Bearer API key at [dynamicqr.io/api-keys](https://dynamicqr.io/api-keys) (Pro: 60 req/min, Business: 300 req/min):

```http
Authorization: Bearer dqr_live_<your_token>
```

## Endpoint Overview

| Group | Endpoints |
| --- | --- |
| **Account** | `GET /api/v1/usage` |
| **QR Codes** | `GET / POST /api/v1/qr-codes`, `GET / PATCH / DELETE /api/v1/qr-codes/{id}`, `PUT /api/v1/qr-codes/{id}/tags`, `GET /api/v1/qr-codes/{id}/download/{png\|svg}` |
| **Analytics & Reports** | `GET /api/v1/qr-codes/stats`, `GET /api/v1/qr-codes/stats/export`, `GET /api/v1/qr-codes/{id}/stats`, `GET /api/v1/qr-codes/{id}/stats/export`, `POST /api/v1/qr-codes/{id}/share` |
| **Bulk & Print** | `POST /api/v1/qr-codes/import` (CSV up to 500), `POST /api/v1/qr-codes/export` (ZIP up to 200), `POST /api/v1/qr-codes/print-sheet` (A4/Letter PDF up to 120) |
| **Webhooks** | `GET / POST / PATCH / DELETE /api/v1/webhooks`, `POST /api/v1/webhooks/{id}/test` |
| **Custom Domains** | `GET / POST / PATCH / DELETE /api/v1/domains`, `POST /api/v1/domains/{id}/verify`, `POST /api/v1/domains/{id}/ssl` |

## Full Interactive Guides

- [Quickstart & Multi-Language Snippets](https://dynamicqr.io/docs)
- [REST API v1 Reference](https://dynamicqr.io/docs/api)
- [Remote MCP Server Guide](https://dynamicqr.io/docs/mcp)
- [Real-Time Scan Webhooks](https://dynamicqr.io/docs/webhooks)
- [Smart Redirects, Custom Domains & Client Reports](https://dynamicqr.io/docs/smart-redirects)
- [Official TypeScript & Go SDKs](https://github.com/dynamicqrio/dynamicqr-sdk)

## License

MIT

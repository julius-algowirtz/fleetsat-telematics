# FleetSat Telematics: Cloudflare Architecture

## Stack

| Layer | Service | Purpose |
|-------|---------|---------|
| Frontend | Cloudflare Pages | Static PWA (driver map, fleet dashboard) |
| API | Cloudflare Workers | REST + WebSocket endpoints |
| Realtime | Durable Objects | Per-fleet live state, position fan-out |
| Database | Cloudflare D1 | Users, vehicles, fleets, hazards, audit |
| Object Storage | R2 | Trip logs, export files |
| Queue | Cloudflare Queues | Batch aggregation jobs |
| Cache | Cloudflare KV | Session tokens, rate limits |
| Map Tiles | OpenFreeMap (free) | OSM-based basemap via MapLibre GL |

## Data Flow

```
Driver Phone (browser GPS)
  → HTTPS POST / WebSocket → Cloudflare Worker (edge)
    → validate + timestamp
    → Durable Object (per-fleet live state)
      → fan-out to subscribed WebSocket clients (fleet map)
    → D1 (position history, batched)
    → Queues → aggregation Worker → segment stats → D1
```

## Key Components

### 1. Ingestion Worker
- Accepts position batches from drivers.
- Validates: lat/lng bounds, speed plausibility, accuracy threshold, timestamp freshness.
- Writes to the fleet's Durable Object for immediate fan-out.
- Batches historical points to D1 every 30s or 100 points.

### 2. Fleet Durable Object
- One DO per fleet. Holds current position state for all active vehicles.
- WebSocket clients (driver map, fleet dashboard) connect to this DO.
- On position update, broadcasts to all connected viewers.
- Evicts positions older than staleness threshold.

### 3. Aggregation Worker
- Consumes from Cloudflare Queue.
- Groups observations by road segment (H3 or simple grid), direction, time bucket.
- Computes average speed, sample count, confidence.
- Writes to D1 `segment_stats` table.

### 4. Map Frontend
- MapLibre GL with OpenFreeMap Liberty style (free, no API key).
- WebSocket connection to Fleet DO for live updates.
- Renders vehicles as directional markers with colour-coded speed.
- Shows traffic overlay with segment colouring.

### 5. Auth
- Session tokens stored in KV.
- Role-based access checks at every endpoint.
- Fleet-scoped data isolation enforced at DO level.

## Deployment

```
wrangler pages deploy www/          # frontend
wrangler deploy workers/ingestion/  # API worker
wrangler deploy workers/aggregation/ # queue consumer
```

## Custom Domain

- `www.fleetsatv2x.net` → CNAME → `fleetsat-telematics.pages.dev`
- `fleetsatv2x.net` → redirect → `www.fleetsatv2x.net`

## Scaling Considerations

- Durable Objects handle fan-out per fleet; fleets are naturally sharded.
- D1 handles up to 10 GB per database — sufficient for 90-day position retention at moderate fleet sizes.
- For larger scale, position history moves to R2 with batch exports; D1 keeps only hot data.
- Aggregation runs in Queue consumers, independent of request path.

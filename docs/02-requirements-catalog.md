# FleetSat Telematics: Requirements Catalog

This document lists every functional and non-functional requirement for the FleetSat platform, what each requirement does, and why it exists.

## Functional Requirements

### FR-01 Driver Identity and Consent
- Driver signs up with email or phone, verifies identity, grants explicit location-sharing consent.
- Consent is revocable at any time. Sharing pauses immediately on revocation.
- Why: privacy compliance (Kenya Data Protection Act 2019) and user trust.

### FR-02 Vehicle Enrolment
- Fleet admin registers vehicle with plate number, type, and assignment.
- Vehicle is linked to a driver or driver pool.
- Why: associates observations with a known asset for accountability and reporting.

### FR-03 Browser Location Capture
- Driver's browser captures GPS position, speed, heading, and accuracy at configurable intervals (default 5s).
- Works on any modern browser with Geolocation API. No app install required.
- Why: lowest-friction onboarding path for initial deployment.

### FR-04 Live Position Ingestion
- Positions are sent to Cloudflare Workers via WebSocket or HTTPS POST.
- Server validates coordinates, accuracy, speed plausibility, and timestamps before acceptance.
- Why: garbage data poisons traffic intelligence; validation is a prerequisite.

### FR-05 Live Fleet Map
- Authorized users see participating vehicles as coloured moving dots on MapLibre with OpenFreeMap/OSM tiles.
- Markers show heading direction, speed colour, and staleness (grey for stale, faded for offline).
- Old positions expire after a configurable threshold (default 120s).
- Why: the core shared-awareness feature. Stale data displayed as live is dangerous.

### FR-06 Traffic Aggregation
- Position observations are aggregated by road segment, direction, and time bucket.
- Produces average speed, sample count, and confidence indicator per segment.
- Why: enables route recommendations and traffic pattern analysis.

### FR-07 Route Recommendations
- Given origin and destination, compare candidate routes using live segment data.
- Recommend the route with lowest expected travel time, with confidence and data-age disclosure.
- Why: helps drivers avoid congestion; the economic value proposition.

### FR-08 Verified Hazard Catalogue
- Authorized administrators add hazard locations (blind corners, black spots) with type, severity, and verification status.
- Drivers approaching a verified hazard receive an advisory alert if speed and heading indicate approach.
- Why: addresses a specific, measurable safety gap at known dangerous locations.

### FR-09 Speed Display
- Drivers can see the reported speed of nearby participating vehicles.
- Colour-coded: green (free flow), amber (moderate), red (slow/queued).
- Why: helps drivers anticipate conditions ahead, especially around corners and junctions.

### FR-10 Daily Traffic Reports
- System logs daily traffic patterns by corridor, starting from lowest-congestion day.
- Generates daily summary for fleet administrators.
- Why: operational insight for route planning and fleet efficiency.

### FR-11 Driver Shift Controls
- Driver can start/stop sharing explicitly. Sharing auto-stops after a configurable shift timeout.
- Why: prevents accidental tracking outside work hours.

### FR-12 Fleet Dashboard
- Fleet admin sees all enrolled vehicles on one map, with status, last update time, and alerts.
- Why: core B2B value proposition.

### FR-13 Role-Based Access Control
- Roles: driver, fleet_admin, safety_manager, agency_viewer.
- Each role sees only authorized data. Agency roles see aggregated data, not individual vehicle identities (unless authorized).
- Why: security and privacy boundary.

### FR-14 Audit Logging
- Every access control change, consent change, and data export is logged with timestamp, actor, and action.
- Why: compliance requirement and security investigation trail.

### FR-15 IoT Gateway Ingestion (V2I Phase)
- ESP32/Raspberry Pi gateways at intersections send signed telemetry (queue length, vehicle count, speed) to FleetSat.
- Signatures verified server-side. Unsigned data rejected.
- Why: extends awareness beyond phone-carrying vehicles to infrastructure-level sensing.

### FR-16 Traffic Signal Recommendation (Future Pilot)
- System generates signal timing recommendations based on congestion and speed data per approach.
- Recommendations are advisory only; never sent directly to a controller without authority approval and safety gates.
- Why: intelligent traffic management requires institutional trust and rigorous safety validation.

## Non-Functional Requirements

### NFR-01 Availability
- Target 99.9% uptime for ingestion and map services.
- Why: drivers depend on the map during shifts.

### NFR-02 Latency
- Position-to-map display target under 3 seconds for 95th percentile.
- Why: stale-looking markers defeat the purpose of live awareness.

### NFR-03 Scalability
- Architecture must support 10,000+ concurrent vehicles using Cloudflare Durable Objects and WebSockets.
- Why: Kenya's matatu and boda boda fleet is massive.

### NFR-04 Privacy
- No individual vehicle data visible outside authorized fleet scope.
- Aggregated traffic data is the only data shown to non-fleet users.
- Why: legal and ethical requirement.

### NFR-05 Security
- All API endpoints require authentication. Rate limiting on ingestion. Input validation on every boundary.
- Why: a safety-relevant platform cannot tolerate injection or spoofing attacks.

### NFR-06 Data Retention
- Position data retained for 90 days, then aggregated and raw points deleted.
- Why: reduces liability and storage cost while preserving analytical value.

### NFR-07 Offline Tolerance
- System displays stale markers clearly; does not fabricate positions.
- Why: presenting stale data as live is worse than showing nothing.

### NFR-08 Cost Efficiency
- Cloudflare free/low-cost tier sufficient for initial deployment.
- Free OSM/OpenFreeMap tiles for basemap.
- Why: startup economics.

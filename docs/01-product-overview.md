# FleetSat Telematics: Product Overview

## 1. Company and vision

FleetSat Telematics is a Kenya-focused mobility-technology concept founded and led by **Julius Algowirtz, Founder and CEO**. Julius is a computer programmer and electronics engineer with an interest in orbital mechanics and kinematics. His interest in motion, position, speed, direction, and changing trajectories, provides a conceptual inspiration for FleetSat's focus on shared vehicle awareness.

**Vision:** give participating drivers, fleet operators, and, subject to future approvals, transport authorities a more useful, timely picture of road movement and traffic demand.

**Mission:** connect authorized vehicle and roadside observations to practical, privacy-conscious information that supports informed fleet operations and safer road decisions.

## 2. FleetSat as a V2X platform

FleetSat is intended to be a **vehicle-to-everything (V2X) mobility platform**, developed in phases.

- **V2N — vehicle-to-network, initial phase:** the driver's phone sends GPS observations through a mobile network to FleetSat's cloud services.
- **Cloud-mediated V2V awareness, initial phase:** FleetSat shares authorized fleet-vehicle information from the cloud to other authorized drivers and fleet dashboards.
- **V2I — vehicle-to-infrastructure, later phase:** approved roadside gateways and intersection systems exchange sensor or operational data with FleetSat.
- **V2P — vehicle-to-pedestrian, not initial scope.**

### ADS-B inspiration

FleetSat borrows the **shared-awareness concept** from ADS-B (Automatic Dependent Surveillance-Broadcast), not aviation equipment, radio protocols, or regulatory status.

## 3. Product capabilities

- **Browser-based driver experience:** responsive PWA for GPS-equipped phones.
- **Live fleet awareness:** last accepted position, heading, reported speed, location accuracy, observation time, stale/offline state.
- **Traffic intelligence and routing:** aggregate speeds and travel times by road segment, direction, and time bucket.
- **Verified hazard awareness:** managed hazard catalogue including verified sharp corners and other approved road hazards.
- **Roadside sensing and intersection insights:** read-only IoT/V2I phase for queue, speed, arrival, turning-movement analytics.
- **Public-agency and control-room operations:** role-separated workspaces for NTSA, National Police Service traffic units, and road-authority traffic management centres.

## 4. How FleetSat may contribute to safety

Earlier awareness of potential conflicts, better visibility of stale or uncertain reports, hazard warnings for known locations, improved route decisions, and fleet coaching. These mechanisms may support safer decisions; they do not establish a measured crash reduction without a controlled, exposure-adjusted evaluation.

## 5. Delivery roadmap

1. **Foundation:** identity, fleet/vehicle enrolment, driver consent, browser location capture, secured ingestion, authorized live map.
2. **Fleet intelligence:** traffic aggregation, quality/confidence display, daily corridor reports, route alternatives.
3. **Road-hazard pilot:** verified hazard catalogue, alert logic, test routes, human-factors review.
4. **Read-only IoT:** sensor/gateway onboarding, signed telemetry, health monitoring, queue and approach analytics.
5. **Simulation and shadow operations:** traffic-signal recommendations in SUMO without controlling public lights.
6. **Approved pilot consideration:** only after legal, authority, safety-engineering, cybersecurity, and operational approvals.

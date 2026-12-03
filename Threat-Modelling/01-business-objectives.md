# Business Needs and Compliance Requirements

## Business Context & Strategic Objective
Following the executive presentation, senior leadership at **Lockheed Martin** approved **ThingsBoard** as the strategic platform to scale Operational Technology (OT) and Information Technology (IT) infrastructure monitoring across manufacturing plants and military installations. The primary operational goal is to shift from reactive alarm handling to proactive anomaly detection—improving facility performance and integrating telemetry with a new AI-driven predictive maintenance model to reduce OT and IT asset maintenance costs.

## System Classification & Exposure
* **Asset Criticality:** Crown Jewel system processing and storing highly confidential defense and manufacturing data.
* **Network Exposure:** Must be internet-accessible to ingest real-time IoT telemetry from distributed manufacturing facilities.

## Security, Resilience & Compliance Requirements
* **Maximum Security Posture:** Given Lockheed Martin's defense sector profile, the platform requires hardened, defense-in-depth security controls against advanced persistent threats (APTs).
* **Availability & Resilience:** Must be fault-tolerant and resilient against cyberattacks to ensure continuous operational visibility.
* **Regulatory & Audit Scope:** Subject to strict compliance audits by internal Sarbanes-Oxley (SOX) teams and the U.S. Department of Defense (DoD).
* **Endpoint & Access Controls:** Every end user logging into the application must operate from a strictly air-gapped environment or a strictly hardened account and OS.

# 🛡️ Threat Analysis

## 🎯 Objective

Assess cybersecurity threats against ThingsBoard Community Edition (CE) in a hypothetical defense-sector deployment, connecting application processes, trust boundaries, adversary behaviors, target controls and expected residual risk.

## 📋 Business Security Requirements

| Requirement | Business expectation |
|---|---|
| Criticality | Crown Jewel |
| Classification | Highly Confidential |
| Exposure | Public HTTPS and internet-accessible IoT telemetry |
| Availability | 99.999% across the entire platform |
| RPO / RTO | ≤ 40 minutes / ≤ 60 minutes |
| Human access | Authorized isolated VDI; privileged infrastructure access through VDI or PAW |
| Security posture | Defense-in-depth and APT resilience |
| Compliance | SOX and applicable DoD requirements |
| Investment | High innovation; no predefined budget constraint |

## 👥 Threat Actors

| Actor | Motivation | Capability | Scope |
|---|---|---|---|
| Nation-state APT | Espionage and disruption | Very high | Current |
| Organized cybercrime | Extortion and financial gain | High | Current |
| Malicious insider | Theft or sabotage | Variable | Current |
| Negligent insider | Unintentional violations | Variable | Current |
| Industrial espionage | Intellectual property theft | High | Current |
| Hacktivist | Ideological disruption | Variable | Current |
| Opportunistic attacker | Unauthorized access | Variable | Current |
| Compromised third-party AI agent | Unauthorized information access | Undetermined | Future |

These are planning assumptions, not evidence of active targeting.

## 🏗️ Target Technology Architecture

| Domain | Target capabilities |
|---|---|
| Governance and deployment | AWS Organizations, IAM, SCPs, GitHub Actions, Terraform |
| Human identity | Entra ID OIDC, MFA, Conditional Access, routine local human login disabled subject to validation |
| Trusted access | Isolated VDI, PAW, PAM, JIT |
| Public ingress | ALB, WAF, DDoS protection; NLB for MQTT |
| Machine identity | X.509, mTLS, enterprise PKI |
| Authorization | CE native permissions plus external authorization and API security |
| Compute and messaging | EC2 monolithic deployment, validated failover, distributed Kafka |
| Database | RDS PostgreSQL Multi-AZ, private connectivity |
| Management | Systems Manager and federated IAM |
| Encryption and secrets | KMS, Secrets Manager, HTTPS, WSS, MQTTS, database and Kafka TLS, encrypted storage and backups |
| Monitoring | CloudWatch, CloudTrail, VPC Flow Logs, Microsoft Sentinel |
| Recovery | Encrypted AMIs, RDS snapshots, PITR, AWS Backup and isolated recovery assets |

## 🚧 Trust Boundaries and Processes

| Boundary | Scope |
|---|---|
| TB01 — External Users   | Administrators, customer users and API clients |
| TB02 — IoT Environment     | Devices and gateways |
| TB03 — ThingsBoard CE   | Five logical application processes |
| TB04 — RDS PostgreSQL      | D1 Users and Roles; D2 Entities and Device Credentials; D3 Telemetry and Alarms; D4 Configurations and Audit Logs |
| TB05 — External Services     | Email, SMS, collaboration services and webhooks |

| Process | Name |
|---|---|
| 1.0 | Identity and Access Management |
| 2.0 | Tenant, Customer and Asset Management |
| 3.0 | Dashboards and REST API |
| 4.0 | Telemetry and RPC Management |
| 5.0 | Rule Engine and Alarm Management |

## 🔎 STRIDE Classification

| S | T | R | I | D | E |
|---|---|---|---|---|---|
| Spoofing | Tampering | Repudiation | Information Disclosure | Denial of Service | Elevation of Privilege |

## 📊 Proposed Risk Assessment Matrix

**Risk score = Likelihood × Business Impact.** Inherent risk assumes no mitigating controls; expected residual risk assumes the specified target controls are implemented and effective, except where architectural limitations remain unresolved. Neither is a measured probability or validated residual risk.

| Score | Likelihood | Business impact |
|---|---|---|
| 5 | Almost certain | Critical — severe confidential data exposure or platform-wide operational loss |
| 4 | Likely | Major — significant operational or regulatory consequences |
| 3 | Possible | Moderate — material but contained disruption |
| 2 | Unlikely | Minor — localized limited consequences |
| 1 | Rare | Negligible — minimal business consequences |

| Likelihood ↓ / Impact → | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|
| 5 | 🟡 5 | 🟡 10 | 🟠 15 | 🔴 20 | 🔴 25 |
| 4 | 🟢 4 | 🟡 8 | 🟠 12 | 🟠 16 | 🔴 20 |
| 3 | 🟢 3 | 🟡 6 | 🟡 9 | 🟠 12 | 🟠 15 |
| 2 | 🟢 2 | 🟢 4 | 🟡 6 | 🟡 8 | 🟡 10 |
| 1 | 🟢 1 | 🟢 2 | 🟢 3 | 🟢 4 | 🟡 5 |

| Rating | Score |
|---|---|
| 🟢 Low | 1–4 |
| 🟡 Medium | 5–11 |
| 🟠 High | 12–19 |
| 🔴 Critical | 20–25 |

Scores are expressed as L × I = score (rating). Impact is conservatively held constant unless a reduction is justified. Likelihood values are illustrative engineering judgments, not empirical estimates. Risk appetite and acceptance thresholds require business approval.

## 🛡️ Consolidated Threat Assessment Matrix

| Trust Boundary | Application Process | Potential Threat — MITRE ATT&CK | STRIDE | Inherent Risk | Mitigation Security Control | Expected Residual Risk | Business Impact |
|---|---|---|---|---|---|---|---|
| TB01 | 1.0 IAM | TH-01: Identity impersonation — T1078 Valid Accounts | S | 4 × 5 = 20 (Critical) | Entra ID, phishing-resistant MFA, Conditional Access, VDI | 1 × 5 = 5 (Medium) | Confidential information exposure |
| TB01 | 1.0 IAM | TH-02: Unauthorized token use — T1528 Steal Application Access Token | S | 4 × 5 = 20 (Critical) | Short token lifetime, secure storage, revocation validation | 2 × 5 = 10 (Medium) | Unauthorized application access |
| TB01 | 1.0 IAM | TH-03: Compromised endpoint — T1078 (related) | S | 4 × 5 = 20 (Critical) | Isolated VDI, PAW, EDR, endpoint compliance | 2 × 5 = 10 (Medium) | Loss of trusted access |
| TB01 | 1.0 IAM | TH-04: Unattributable activity — no direct mapping | R | 3 × 4 = 12 (High) | Individual identities, protected audit evidence, Sentinel | 1 × 4 = 4 (Low) | Audit accountability loss |
| TB01 | 3.0 API | TH-05: Unauthorized operational information access — T1213 (related) | I | 4 × 5 = 20 (Critical) | Resource-level authorization, API policy enforcement, DLP | 3 × 5 = 15 (High) | Confidential manufacturing data exposure |
| TB01 | 3.0 API | TH-06: Public application disruption — T1499 Endpoint Denial of Service | D | 4 × 5 = 20 (Critical) | ALB, WAF, rate limits, DDoS protection | 3 × 5 = 15 (High) | Availability objective violation |
| TB02 | 4.0 Telemetry | TH-07: Device impersonation — T0856 Spoof Reporting Message (ICS) | S | 4 × 5 = 20 (Critical) | X.509, mTLS, PKI lifecycle | 1 × 5 = 5 (Medium) | Untrustworthy device identity |
| TB02 | 4.0 Telemetry | TH-08: Telemetry manipulation — T0832 Manipulation of View (ICS, related) | T | 4 × 5 = 20 (Critical) | Integrity validation, authenticated transport, anomaly detection | 2 × 5 = 10 (Medium) | Incorrect maintenance decisions |
| TB02 | 4.0 RPC | TH-09: Unauthorized device operations — T0855 Unauthorized Command Message (ICS) | E/T | 4 × 5 = 20 (Critical) | External RPC authorization, command governance, audit | 3 × 5 = 15 (High) | Unauthorized device operations |
| TB02 | 4.0 Telemetry | TH-10: Telemetry interruption — T0804 Block Reporting Message (ICS) | D | 4 × 5 = 20 (Critical) | NLB, resilient ingestion, persistent messaging, monitoring | 3 × 5 = 15 (High) | Loss of operational visibility |
| TB02 | 4.0 Telemetry | TH-11: Telemetry exposure — T0882 Theft of Operational Information (ICS) | I | 4 × 5 = 20 (Critical) | MQTTS, mTLS, segmentation | 1 × 5 = 5 (Medium) | Highly Confidential OT data exposure |
| TB03 | 1.0 IAM | TH-12: Excessive privileges — T1078 (related) | E | 4 × 5 = 20 (Critical) | External authorization, PAM, JIT, separation of duties | 3 × 5 = 15 (High) | Platform-wide unauthorized administration |
| TB03 | 2.0 Entity Management | TH-13: Tenant isolation failure — T1213 (related) | I/E | 4 × 5 = 20 (Critical) | Entity-level authorization, isolation testing | 3 × 5 = 15 (High) | Cross-tenant disclosure |
| TB03 | 2.0 Entity Management | TH-14: Unauthorized entity changes — T1565.001 Stored Data Manipulation | T | 4 × 4 = 16 (High) | Granular authorization, change governance, audit | 2 × 4 = 8 (Medium) | Incorrect asset inventory |
| TB03 | 3.0 API | TH-15: Public-facing application compromise — T1190 Exploit Public-Facing Application | E | 4 × 5 = 20 (Critical) | WAF, API security, hardening, vulnerability management | 2 × 5 = 10 (Medium) | Application confidentiality and integrity loss |
| TB03 | 3.0 Dashboards | TH-16: Incorrect dashboard information — T0832 Manipulation of View (ICS) | T | 4 × 5 = 20 (Critical) | Configuration governance, authorization, integrity checks | 2 × 5 = 10 (Medium) | Misleading operational decisions |
| TB03 | 4.0 Telemetry | TH-17: Message processing interruption — T1499 (related) | D | 4 × 5 = 20 (Critical) | Resilient Kafka, capacity monitoring, validated failover | 3 × 5 = 15 (High) | Delayed telemetry and anomaly detection |
| TB03 | 5.0 Rule Engine | TH-18: Unauthorized rule changes — T1565.001 | T | 4 × 5 = 20 (Critical) | Restricted administration, configuration governance, approvals | 2 × 5 = 10 (Medium) | Incorrect event processing |
| TB03 | 5.0 Alarms | TH-19: Alarm manipulation — T0838 Modify Alarm Settings (ICS) | T | 4 × 5 = 20 (Critical) | Restricted alarm administration, audit, Sentinel | 2 × 5 = 10 (Medium) | Missed abnormal conditions |
| TB03 | All processes | TH-20: Application unavailability — T0814 Denial of Service (ICS, related) | D | 5 × 5 = 25 (Critical) | EC2 failover, ALB health checks, automated recovery testing | 3 × 5 = 15 (High) | Entire-platform availability violation |
| TB04 | 1.0 / D1 | TH-21: Authentication information exposure — T1552 Unsecured Credentials (related) | I | 4 × 5 = 20 (Critical) | KMS, password hashing, Secrets Manager, restricted DB access | 1 × 5 = 5 (Medium) | Human identity compromise |
| TB04 | 4.0 / D2 | TH-22: Device credential exposure — T1552 (related) | I | 4 × 5 = 20 (Critical) | PKI, encrypted storage, DB least privilege | 1 × 5 = 5 (Medium) | Machine identity compromise |
| TB04 | 2.0 / D1–D2 | TH-23: Persistent record modification — T1565.001 | T | 4 × 5 = 20 (Critical) | Database least privilege, auditing, restricted administration | 2 × 5 = 10 (Medium) | Identity and asset record integrity loss |
| TB04 | 3.0 / 5.0 / D3 | TH-24: Operational data exposure — T0882 (ICS) | I | 4 × 5 = 20 (Critical) | RDS KMS encryption, TLS, private subnets, access governance | 1 × 5 = 5 (Medium) | Historical telemetry disclosure |
| TB04 | 3.0 / 5.0 / D3–D4 | TH-25: Persistent data manipulation — T1565.001 | T | 4 × 5 = 20 (Critical) | Database auditing, integrity validation, protected backups | 2 × 5 = 10 (Medium) | Unreliable operational records |
| TB04 | 3.0 / D4 | TH-26: Audit evidence manipulation — T1070 Indicator Removal | T/R | 3 × 4 = 12 (High) | Protected forwarding, immutable external logs, Sentinel | 1 × 4 = 4 (Low) | Reduced forensic and regulatory evidence |
| TB04 | All / D1–D4 | TH-27: Database availability loss — T1485 Data Destruction (related) | D/T | 4 × 5 = 20 (Critical) | RDS Multi-AZ, PITR, protected snapshots, recovery testing | 2 × 5 = 10 (Medium) | RPO/RTO or availability violation |
| TB05 | 5.0 Notifications | TH-28: Unauthorized integration disclosure — T0882 (ICS) | I | 4 × 5 = 20 (Critical) | Destination authorization, egress governance, DLP | 2 × 5 = 10 (Medium) | Confidential information exposure |
| TB05 | 5.0 Notifications | TH-29: Untrusted service communication — T1557 Adversary-in-the-Middle (related) | S/T | 4 × 4 = 16 (High) | TLS certificate validation, authenticated integrations, Secrets Manager | 1 × 4 = 4 (Low) | Loss of integration trust |
| TB05 | 5.0 Notifications | TH-30: Notification interruption — T1498 Network Denial of Service (related) | D | 4 × 4 = 16 (High) | Delivery monitoring, retries, redundant channels | 2 × 4 = 8 (Medium) | Delayed operational response |
| TB01 | 1.0 IAM | TH-31: Federation compromise — T1078.004 Cloud Accounts | S/E | 4 × 5 = 20 (Critical) | Entra ID identity protection, Conditional Access, federation validation | 2 × 5 = 10 (Medium) | Central authentication compromise |
| TB03 | All processes | TH-32: Cloud administration compromise — T1078.004 | S/E | 4 × 5 = 20 (Critical) | Federated IAM, SCPs, PAM, JIT, PAW, CloudTrail | 2 × 5 = 10 (Medium) | Unauthorized infrastructure changes |
| TB03 | All processes | TH-33: Supply-chain compromise — T1195 Supply Chain Compromise | T | 4 × 5 = 20 (Critical) | Protected pipelines, federated identities, dependency scanning, signing, approvals | 2 × 5 = 10 (Medium) | Application and infrastructure integrity loss |
| TB03 | All processes | TH-34: Monitoring impairment — T1562 Impair Defenses | T/D | 4 × 4 = 16 (High) | CloudWatch, CloudTrail, VPC Flow Logs, Sentinel, protected forwarding | 2 × 4 = 8 (Medium) | Reduced detection capability |
| TB03 / TB04 | All processes | TH-35: Recovery asset compromise — T1490 Inhibit System Recovery | T/D | 4 × 5 = 20 (Critical) | Vault Lock, isolated backups, KMS, restoration testing | 1 × 5 = 5 (Medium) | Recovery objective violation |
| TB03 / TB04 | All processes | TH-36: Ransomware impact — T1486 Data Encrypted for Impact | T/D | 4 × 5 = 20 (Critical) | EDR, isolation, least privilege, immutable backups | 2 × 5 = 10 (Medium) | Operational disruption and information loss |

## 📈 Risk Distribution

| Rating | Inherent | Expected residual |
|---|---:|---:|
| Critical | 30 | 0 |
| High | 6 | 8 |
| Medium | 0 | 25 |
| Low | 0 | 3 |

## ⚠️ Architectural Constraints and Validation

- **Authorization:** TH-05, TH-09, TH-12 and TH-13 remain High because external enforcement across web, REST, WebSocket and RPC is not yet demonstrated. OIDC alone does not solve CE permission limitations.
- **Availability:** TH-06, TH-10, TH-17 and TH-20 remain High. Five-nines availability permits approximately 5 minutes 15 seconds of annual downtime. A 60-minute recovery exceeds that allowance by approximately 11.4 times. CE single-active-instance constraints, failover and Kafka compatibility require validation; Multi-AZ infrastructure alone is insufficient.
- **Control assumptions:** PKI, DLP, EDR, immutable logging, external authorization and recovery isolation are proposed capabilities, not verified deployments. NLB and ALB do not independently provide end-to-end machine authentication or authorization.
- **Risk acceptance:** No risk is accepted solely because its projected score is lower. Actual residual risk requires evidence of implementation, effectiveness and business approval.
- **Compliance:** Technology selection does not establish SOX or DoD compliance.

## 🔮 Future Scope

AI predictive maintenance, third-party AI agents and GCP optimization are excluded from the current scoring baseline. Reassess once their architecture and information flows are defined.

## 📚 References

- [MITRE ATT&CK Enterprise](https://attack.mitre.org/matrices/enterprise/)
- [MITRE ATT&CK ICS](https://attack.mitre.org/matrices/ics/)
- [CISA Cybersecurity Advisories](https://www.cisa.gov/news-events/cybersecurity-advisories)
- [CISA Critical Manufacturing Sector](https://www.cisa.gov/topics/critical-infrastructure-security-and-resilience/critical-infrastructure-sectors/critical-manufacturing-sector)
- [NSA Cybersecurity](https://www.nsa.gov/Cybersecurity/)
- [AWS Security Bulletins](https://aws.amazon.com/security/security-bulletins/)
- [Microsoft Security Insider](https://www.microsoft.com/en-us/security/security-insider)
- [ThingsBoard Security Advisories](https://github.com/thingsboard/thingsboard/security)

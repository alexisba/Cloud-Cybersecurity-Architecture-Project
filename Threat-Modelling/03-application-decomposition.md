# Application Decomposition

## 🎯 Objective

Application decomposition establishes a comprehensive understanding of the ThingsBoard Community Edition (CE) platform, its functional components, information flows, identities, trust boundaries, communication interfaces and native security capabilities.

The objective is to identify the application attack surface and establish a technical baseline for subsequent cybersecurity risk assessment, ensuring alignment with the established business objectives and target technology architecture.

The assessment considers ThingsBoard CE as a Crown Jewel system responsible for processing Highly Confidential OT and IT operational information.

## 🏗️ Application Architecture Overview

| Component | As-Is Architecture | Target Architecture |
|---|---|---|
| Application | ThingsBoard CE 4.3.1.9 | ThingsBoard CE |
| Deployment model | Single-node monolithic | EC2 monolithic cluster |
| Compute | Amazon EC2 | Multi-AZ Amazon EC2 |
| Database | Amazon RDS PostgreSQL | Highly available RDS PostgreSQL |
| Message processing | Native application queue | Distributed Kafka |
| Human authentication | Local credentials and JWT | Microsoft Entra ID OIDC |
| Authorization | Native CE authority levels | Native authorization and compensating controls |
| Application exposure | Private laboratory environment | Secured public web access |
| Standard user access | Web browser | Web browser through authorized isolated VDI |
| Privileged infrastructure access | AWS Systems Manager | Authorized VDI or PAW |
| Security monitoring | Native application logs | Microsoft Sentinel |
| Disaster recovery | AMI and RDS snapshots | Automated and protected recovery capabilities |

## 👥 External Entities

External entities represent human users, devices, applications and services interacting with the ThingsBoard platform.

| ID | External Entity | Business or Technical Purpose |
|---|---|---|
| E-01 | System Administrator | Platform-wide administration |
| E-02 | Tenant Administrator | Tenant resource administration |
| E-03 | Customer User | Operational monitoring and assigned resource interaction |
| E-04 | IoT Device | Telemetry ingestion and device communication |
| E-05 | IoT Gateway | Aggregated device communication |
| E-06 | API Client | Programmatic application interaction |
| E-07 | Email Service | Operational notifications |
| E-08 | SMS Service | Operational notifications |
| E-09 | Collaboration Platform | Operational alert distribution |
| E-10 | External Webhook | Event-driven external communication |
| E-11 | Microsoft Entra ID | Centralized human authentication — Target |
| E-12 | Microsoft Sentinel | Centralized security monitoring — Target |
| E-13 | AI Predictive Maintenance Platform | Operational analytics — Future |

## ⚙️ Application Functional Decomposition

ThingsBoard CE operates as a monolithic application containing multiple logical functional processes.

| ID | Application Process | Functional Responsibilities |
|---|---|---|
| P-01 | Identity & Access Management | Authentication, JWT issuance, authorization and tenant isolation |
| P-02 | Tenant, Customer & Asset Management | Tenant administration, customers, users, devices, assets and entity relationships |
| P-03 | Dashboards & REST API | Web interaction, programmatic access, dashboards and operational data visualization |
| P-04 | Telemetry & RPC Management | Device authentication, telemetry ingestion, attributes and remote procedure calls |
| P-05 | Rule Engine & Alarm Management | Message processing, rule execution, alarms, notifications and external integrations |

## 🗄️ Data Store Identification

| ID | Logical Data Store | Information Stored |
|---|---|---|
| D-01 | Users & Roles | User identities, password hashes, authority levels and authentication-related records |
| D-02 | Entities & Device Credentials | Tenants, customers, assets, devices, relationships and device credentials |
| D-03 | Telemetry & Alarms | Operational telemetry, historical measurements, attributes and alarm records |
| D-04 | Configurations & Audit Logs | Application configurations, rule chains, dashboard configurations and audit records |

## 🚧 Trust Boundaries

Trust boundaries identify transitions between components operating under different security contexts, identity models or administrative responsibilities.

| ID | Trust Boundary | Security Considerations |
|---|---|---|
| TB-01 | External Human Users | Authentication, endpoint trust and authorization |
| TB-02 | External IoT Environment | Machine identity, telemetry authenticity and encrypted communication |
| TB-03 | ThingsBoard Application | Application authorization, session security and process integrity |
| TB-04 | PostgreSQL Data Environment | Database authentication, encryption and information protection |
| TB-05 | External Services | Authorized information transfer, external service authentication and confidentiality |

### Target Architecture Trust Boundaries

The target architecture introduces additional security contexts that must be considered during subsequent assessments.

| ID | Target Trust Boundary | Security Considerations |
|---|---|---|
| TB-06 | Public Network Perimeter | Public HTTPS and MQTTS exposure |
| TB-07 | Trusted VDI & PAW Environment | Endpoint compliance and privileged access |
| TB-08 | Cloud Management Plane | Federated access and infrastructure authorization |
| TB-09 | Distributed Messaging Environment | Kafka authentication, encryption and message integrity |
| TB-10 | External Identity Provider | OIDC trust relationship and identity lifecycle |
| TB-11 | Security Monitoring Environment | Protected security telemetry and audit evidence |
| TB-12 | Disaster & Cyber Recovery Environment | Backup isolation, encryption and recovery authorization |

## 📥 Application Entry Points

Entry points represent interfaces through which human users, devices and external systems interact with the application and its supporting infrastructure.

| ID | Entry Point | Protocol / Port | As-Is Status | Target Requirement |
|---|---|---|---|---|
| EP-01 | Web Interface | HTTP 8080 / HTTPS 443 | Validated | Public HTTPS |
| EP-02 | REST API | HTTP 8080 / HTTPS 443 | Validated | Secured API access |
| EP-03 | WebSocket | WS / WSS | Validated | WSS |
| EP-04 | MQTT Telemetry | TCP 1883 | Validated | Disable unencrypted MQTT |
| EP-05 | Secure MQTT | TCP 8883 | Requires validation | MQTTS and strong machine authentication |
| EP-06 | HTTP Device API | HTTP / HTTPS | Requires validation | Enable only when required |
| EP-07 | CoAP Transport | UDP / DTLS | Requires validation | Disable unless required |
| EP-08 | OIDC Callback | HTTPS 443 | Target capability | Entra ID integration |
| EP-09 | Infrastructure Management | SSM / HTTPS 443 | Validated | Federated VDI or PAW access |
| EP-10 | PostgreSQL Interface | TCP 5432 | Validated | Private encrypted communication |
| EP-11 | Kafka Interface | Authenticated TLS | Target capability | Private distributed messaging |
| EP-12 | AI Integration | HTTPS / API | Future capability | Authorized workload access |

## 📤 Application Exit Points

Exit points represent interfaces through which information leaves an application process or crosses a defined trust boundary.

| ID | Exit Point | Destination | Information Transferred | Status |
|---|---|---|---|---|
| XP-01 | Web Responses | User browser | Dashboards and operational information | Validated |
| XP-02 | REST API Responses | API clients | Entities, telemetry and metadata | Validated |
| XP-03 | WebSocket | Browser or API client | Real-time operational information | Validated |
| XP-04 | MQTT Responses | IoT devices | Acknowledgements and device communication | Validated |
| XP-05 | RPC | IoT devices | Remote commands | Validated |
| XP-06 | Database Communication | PostgreSQL | Persistent application information | Validated |
| XP-07 | Email Notifications | SMTP service | Operational alarms and notifications | Validated |
| XP-08 | Webhooks | External services | Configured event information | Validated |
| XP-09 | OIDC Communication | Microsoft Entra ID | Authentication information | Target |
| XP-10 | Security Log Forwarding | Microsoft Sentinel | Security and audit events | Target |
| XP-11 | Backup Operations | AWS recovery services | Application and database information | Validated |
| XP-12 | AI Integration | Predictive maintenance platform | Operational telemetry | Future |

## 🔐 Identity & Authorization Model

ThingsBoard Community Edition provides a predefined authorization model based on native application authority levels.

| Native Role | Authorization Scope |
|---|---|
| System Administrator | Platform-wide administration |
| Tenant Administrator | Tenant-wide resource administration |
| Customer User | Assigned customer resources and permitted operations |

### Human and Machine Identities

| Identity | Target Authentication | Authorization Requirement |
|---|---|---|
| Standard Application User | Entra ID OIDC | Assigned operational resources |
| Application Administrator | Entra ID OIDC | Restricted administrative permissions |
| Infrastructure Administrator | Federated AWS identity | PAM and time-limited privileges |
| API Client | Governed workload identity | Least-privilege API operations |
| IoT Device | Strong machine identity | Device-specific permissions |
| IoT Gateway | Governed machine identity | Authorized device communication |
| Application Service | Service identity | Required backend resources |
| CI/CD Pipeline | Federated workload identity | Restricted infrastructure deployment |
| AI Service | Governed workload identity | Authorized operational information |

### Authorization Limitations

The following architectural limitations must be considered:

- Fixed native application authority levels.
- Limited granular permission customization.
- Limited native separation of duties.
- Potential excessive administrative privileges.
- Limited customization of customer-level permissions.
- Advanced authorization requirements requiring compensating controls.

## 🛡️ Native Security Control Mapping

The following assessment identifies native security capabilities and architectural limitations relevant to the established business requirements.

| ID | Security Capability | Native CE Assessment |
|---|---|---|
| NSC-01 | Local authentication | Supported |
| NSC-02 | OAuth 2.0 / OIDC authentication | Supported; configuration-dependent |
| NSC-03 | JWT authentication | Supported and functionally validated |
| NSC-04 | API key authentication | Supported; version-dependent |
| NSC-05 | Native role-based authorization | Limited |
| NSC-06 | Granular RBAC | External control required |
| NSC-07 | Tenant isolation | Supported |
| NSC-08 | Separation of duties | Limited |
| NSC-09 | Conditional access | External control required |
| NSC-10 | Privileged access management | External control required |
| NSC-11 | Endpoint compliance | External control required |
| NSC-12 | Local authentication disablement | Requires technical validation |
| NSC-13 | REST API authorization | Limited to native permissions |
| NSC-14 | API rate limiting | Configuration and edition validation required |
| NSC-15 | Advanced API security | External control required |
| NSC-16 | Web application firewall | External control required |
| NSC-17 | WebSocket authentication | Supported |
| NSC-18 | Device access tokens | Supported |
| NSC-19 | X.509 device authentication | Supported; configuration-dependent |
| NSC-20 | MQTT encryption | Supported; configuration-dependent |
| NSC-21 | Mutual TLS | Supported; configuration-dependent |
| NSC-22 | RPC authorization | Limited to native permissions |
| NSC-23 | Certificate lifecycle management | External control required |
| NSC-24 | Password hashing | Supported |
| NSC-25 | HTTPS and WSS | Supported; configuration-dependent |
| NSC-26 | Database TLS | Supported through database and client configuration |
| NSC-27 | Encryption at rest | Infrastructure-dependent |
| NSC-28 | Centralized key management | External control required |
| NSC-29 | Enterprise secrets management | External control required |
| NSC-30 | Data loss prevention | External control required |
| NSC-31 | Application logging | Supported |
| NSC-32 | Administrative audit logging | Supported; coverage requires validation |
| NSC-33 | Rule Engine and alarms | Supported and functionally validated |
| NSC-34 | Security event correlation | External control required |
| NSC-35 | Immutable audit evidence | External control required |
| NSC-36 | User behavior analytics | External control required |
| NSC-37 | Application clustering | Target capability; compatibility requires validation |
| NSC-38 | Distributed message processing | Target capability; configuration-dependent |
| NSC-39 | Database high availability | Infrastructure-dependent |
| NSC-40 | Disaster recovery | Infrastructure-dependent |
| NSC-41 | Cyber recovery | External control required |
| NSC-42 | DDoS protection | External control required |

## ⚠️ Identified Security Gaps

The following preliminary security gaps originate from native application limitations and differences between the existing and target architectures.

| ID | Security Gap | Affected Security Domain |
|---|---|---|
| SG-01 | Limited granular authorization | Identity & Access Management |
| SG-02 | Limited separation of duties | Identity Governance |
| SG-03 | Local human authentication | Authentication |
| SG-04 | Insufficient native endpoint trust enforcement | Endpoint Security |
| SG-05 | Limited advanced API security | Application Security |
| SG-06 | Public web and IoT exposure | Network Security |
| SG-07 | Enterprise certificate lifecycle requirements | Machine Identity |
| SG-08 | Centralized encryption and key management requirements | Data Protection |
| SG-09 | Centralized secrets management requirements | Credential Protection |
| SG-10 | Limited native security event correlation | Security Operations |
| SG-11 | Protected and immutable audit evidence requirements | Regulatory Compliance |
| SG-12 | Single-node As-Is deployment | Availability |
| SG-13 | Unverified five-nines availability | Operational Resilience |
| SG-14 | Unverified recovery objectives | Disaster Recovery |
| SG-15 | Isolated cyber recovery requirements | Cyber Resilience |

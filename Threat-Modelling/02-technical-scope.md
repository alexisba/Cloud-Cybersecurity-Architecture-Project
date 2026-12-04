# Technical Scope & Target Technology Architecture

## 🎯 Technical Objective

The technical architecture is designed to support the deployment of ThingsBoard Community Edition (CE) as a secure, resilient and scalable enterprise platform for OT and IT infrastructure monitoring.

The architecture must satisfy the established business objectives, including Highly Confidential information protection, 99.999% platform availability, regulatory compliance and future AI-driven predictive maintenance capabilities.

Given the native security limitations of ThingsBoard CE, external compensating controls must be evaluated and implemented to mitigate identified security risks.

## 🏗️ As-Is vs. Target Technology Architecture

| Technical Domain | As-Is Technology | Target Technology Architecture |
|---|---|---|
| Cloud Provider | AWS | AWS |
| Cloud Governance | AWS Organizations | Centralized multi-account governance |
| Environment Separation | DEV and PROD accounts | Strict DEV and PROD isolation |
| Application | ThingsBoard CE 4.3.1.9 | ThingsBoard CE |
| Application Architecture | Single-node monolithic | EC2 monolithic cluster |
| Compute | Amazon EC2 | Redundant Amazon EC2 instances |
| Operating System | Ubuntu Server | Security-hardened Ubuntu Server |
| Application Runtime | OpenJDK 17 | Supported and security-hardened Java runtime |
| Database | Amazon RDS PostgreSQL | Highly available Amazon RDS PostgreSQL |
| Message Processing | Native application queue | Distributed Apache Kafka — proposed |
| Load Balancing | Not implemented | AWS Elastic Load Balancing — proposed |
| Network Architecture | Amazon VPC | Segmented Multi-AZ VPC architecture |
| Application Exposure | Private lab access through SSM | Secured public HTTPS web access |
| Standard User Access | Web browser | Web browser through authorized isolated VDI |
| Application Authentication | Local credentials and JWT | Microsoft Entra ID — OIDC |
| Infrastructure Authentication | AWS IAM Identity Center | Federated identity and centralized access management |
| Local Application Accounts | Enabled | Disabled |
| Local Infrastructure Accounts | Available | Interactive local authentication disabled |
| Application Authorization | Fixed native CE roles | Native roles and external authorization controls |
| Privileged Access | Native administrative access | PAM, authorized VDI or PAW |
| API Authentication | JWT and API keys | Centrally governed workload identities |
| API Security | Native application capabilities | External API security enforcement |
| IoT Communication | MQTT | Encrypted MQTT with strong device authentication |
| Device Authentication | Device access tokens | Certificate-based machine authentication — proposed |
| Endpoint Security | Not formally enforced | VDI, PAW, EDR and device compliance |
| Encryption in Transit | Not consistently validated | Mandatory TLS and mTLS where applicable |
| Encryption at Rest | Requires validation | Customer-managed encryption keys |
| Secrets Management | Application and infrastructure configuration | Centralized secrets management |
| Security Monitoring | Native application and infrastructure logs | Microsoft Sentinel |
| Audit Logging | Native application audit capabilities | Centralized, protected audit records |
| Infrastructure as Code | Terraform | Security-governed Terraform pipelines |
| Infrastructure Administration | AWS Systems Manager | Federated and restricted AWS Systems Manager access |
| Application Recovery | AMI backups | Automated AMI backup and recovery |
| Database Recovery | RDS snapshots | Automated RDS snapshots and point-in-time recovery |
| Cyber Recovery | Not validated | Isolated and immutable recovery assets |
| High Availability | Single application instance | Multi-AZ application clustering |
| Regional Resilience | Not implemented | Multi-region disaster recovery — subject to validation |
| AI Integration | Not implemented | Secure AI-driven predictive maintenance integration |
| Continuous Compliance | Not implemented | Automated compliance assessment and audit evidence |

## 🔐 Identity & Access Management

Microsoft Entra ID shall serve as the centralized identity provider for human application authentication using OpenID Connect (OIDC).

### Human Access Requirements

- Publicly accessible ThingsBoard web interface secured through HTTPS.
- Application access restricted to authorized identities and compliant, isolated VDI environments.
- Mandatory multifactor authentication.
- Conditional access and endpoint compliance enforcement.
- Centralized identity lifecycle management.
- Separation of standard and privileged identities.
- Least-privilege access and separation of duties.
- Centralized authentication and access auditing.

### Privileged Infrastructure Access

Privileged access to cloud infrastructure, operating systems, databases and supporting services must originate exclusively from authorized, security-hardened VDI environments or dedicated Privileged Access Workstations (PAWs).

Privileged access must incorporate:

- Privileged Access Management (PAM).
- Just-in-Time (JIT) access.
- Time-limited administrative permissions.
- Strong authentication and authorization.
- Session monitoring and accountability.
- Centralized privileged access auditing.

### Local Account Restrictions

Local interactive authentication shall be disabled across the application and infrastructure wherever technically supported.

Human users must authenticate through centrally governed federated identities.

The following requirements apply:

- Disable native local application authentication for routine human access.
- Disable interactive operating system authentication using local passwords.
- Prevent routine use of standalone local administrative accounts.
- Restrict direct root and database administrative access.
- Eliminate unmanaged human credentials.
- Secure and monitor any technically mandatory system, service or emergency recovery identities.

Any unavoidable local account or authentication exception must be documented, protected, monitored and formally approved.

## 🌐 Network Security & Exposure

The platform must support public web access for authorized human users and internet-based telemetry ingestion from geographically distributed facilities.

Public accessibility does not imply unrestricted access to application resources.

| Service | Target Exposure |
|---|---|
| ThingsBoard web interface | Public HTTPS with enforced access policies |
| REST APIs | Controlled exposure through authorized security enforcement points |
| IoT telemetry ingestion | Public encrypted endpoints |
| EC2 instances | Private network |
| PostgreSQL database | Private network |
| Kafka messaging services | Private network |
| Infrastructure management | Restricted management access |
| SSH | No direct public exposure |
| Backup and recovery services | Restricted private access |

Network security must enforce segmentation, controlled ingress and egress, least-privilege communication and isolation between application, data, management and recovery environments.

## 🔒 Encryption & Cryptographic Requirements

Given the Highly Confidential information classification, encryption must be enforced throughout the application, infrastructure, communication and recovery layers.

### Encryption in Transit

| Communication Channel | Encryption Requirement |
|---|---|
| Human web access | HTTPS — TLS 1.2 minimum, TLS 1.3 preferred |
| REST API communication | HTTPS — TLS 1.2 minimum |
| WebSocket communication | Secure WebSocket (WSS) |
| IoT telemetry | MQTTS with TLS |
| IoT device authentication | Mutual TLS (mTLS) where supported |
| Application-to-database | TLS with server certificate validation |
| Application cluster communication | Authenticated and encrypted communication |
| Kafka communication | TLS with authenticated clients and brokers |
| Identity provider communication | HTTPS with OIDC |
| Security log transmission | Encrypted communication |
| Backup and replication traffic | Encrypted communication |
| AI integration | TLS and authenticated service communication |

### Encryption at Rest

| Information Asset | Encryption Requirement |
|---|---|
| EC2 EBS volumes | AWS KMS-managed encryption |
| RDS PostgreSQL | AWS KMS-managed encryption |
| RDS snapshots | Encrypted using approved KMS keys |
| AMI backups | Encrypted underlying EBS snapshots |
| Kafka persistent storage | Encrypted storage |
| Application secrets | Centralized encrypted secrets storage |
| Security and audit logs | Encrypted storage |
| VDI and PAW storage | Enterprise-managed disk encryption |
| AI datasets and analytical results | Encrypted storage |

### Cryptographic Key Management

- Centralized cryptographic key management.
- Customer-managed AWS KMS keys for supported sensitive AWS resources.
- Separation of key administration and data access permissions.
- Cryptographic key rotation according to organizational policy.
- Centralized certificate lifecycle management.
- Certificate expiration and revocation monitoring.
- Prohibition of hardcoded credentials and cryptographic secrets.
- Protection and auditing of cryptographic operations.
- Evaluation of FIPS 140-3 validated cryptographic modules where required by applicable defense regulations.

## 🛡️ ThingsBoard CE Limitations & Compensating Controls

| ID | Native Limitation or Architectural Gap | Candidate Compensating Control |
|---|---|---|
| CC-01 | Limited granular RBAC | External authorization enforcement |
| CC-02 | Fixed application authority levels | PAM and Just-in-Time access |
| CC-03 | Limited advanced API security policies | API Gateway and API security enforcement |
| CC-04 | Limited native separation of duties | Centralized identity governance |
| CC-05 | Local application authentication | Microsoft Entra ID OIDC and local authentication restrictions |
| CC-06 | Potential audit coverage limitations | Microsoft Sentinel and centralized audit storage |
| CC-07 | Single-node As-Is architecture | EC2 monolithic clustering |
| CC-08 | Potential secrets management limitations | Centralized secrets management |
| CC-09 | Internet-facing application services | WAF and application-layer security enforcement |
| CC-10 | Internet-facing IoT communication | Strong machine identities, mTLS and network security |
| CC-11 | Potential endpoint security gaps | Isolated VDI, PAW and endpoint compliance |
| CC-12 | Infrastructure failure and data loss | Automated backup, failover and recovery capabilities |

Compensating controls must be validated against the deployed ThingsBoard CE version and associated business security requirements.

## 👁️ Security Monitoring & Audit Architecture

Microsoft Sentinel will serve as the centralized Security Information and Event Management (SIEM) platform.

### Security Monitoring Scope

| Log Source | Monitoring Objective |
|---|---|
| Microsoft Entra ID | Authentication and identity-related threats |
| AWS CloudTrail | Cloud administrative activity |
| AWS VPC Flow Logs | Network communication visibility |
| EC2 operating system logs | Host-level security events |
| ThingsBoard application logs | Application activity and security events |
| ThingsBoard audit logs | User activity and administrative operations |
| PostgreSQL logs | Database activity and security events |
| Kafka logs | Messaging infrastructure security |
| API security layer | API activity and suspicious requests |
| WAF logs | Web application threats |
| VDI and PAW logs | Endpoint and privileged access activity |
| EDR telemetry | Endpoint threat detection |
| AWS KMS logs | Cryptographic key usage |
| Backup and recovery logs | Recovery activity and unauthorized modifications |

Security monitoring must support centralized correlation, incident detection, alerting, investigation and regulatory audit evidence.

Log integrity, retention, confidentiality and cross-cloud data transfer requirements must comply with organizational security policies.

## ⚡ High Availability & Operational Resilience

The target architecture will use a ThingsBoard CE monolithic cluster deployed on redundant EC2 instances.

| Requirement | Target |
|---|---|
| Application availability | ≥ 99.999% |
| Availability scope | Entire platform |
| Application redundancy | EC2 monolithic clustering |
| Infrastructure redundancy | Multi-AZ architecture |
| Database availability | Highly available RDS PostgreSQL |
| Message durability | Distributed persistent messaging |
| Failover | Automated where technically supported |
| Operational schedule | 24/7/365 |
| Annual downtime budget | Approximately 5 minutes and 15 seconds |

## 💾 Disaster Recovery & Cyber Recovery

| Recovery Component | Recovery Technology |
|---|---|
| Application and operating system | Amazon Machine Images |
| Database | Amazon RDS snapshots |
| Database transaction recovery | RDS point-in-time recovery |
| Infrastructure configuration | Terraform |
| Application configuration | Protected configuration backups |
| Distributed messaging | Persistent and replicated message storage |
| Cryptographic assets | Governed key and certificate recovery |
| Cyber recovery | Isolated and immutable backups |

### Recovery Objectives

| Metric | Business Requirement |
|---|---|
| Recovery Point Objective (RPO) | ≤ 40 minutes |
| Recovery Time Objective (RTO) | ≤ 60 minutes |
| Service Availability | ≥ 99.999% |

## ♾️ DevSecOps & Infrastructure Governance

Infrastructure provisioning and configuration management shall rely on Terraform and controlled CI/CD processes.

The technical scope includes:

- Infrastructure as Code security scanning.
- Static Application Security Testing (SAST).
- Dynamic Application Security Testing (DAST).
- Software Composition Analysis (SCA).
- Software Bill of Materials (SBOM).
- Secrets detection.
- Vulnerability management.
- Security configuration validation.
- Software supply chain security.
- Automated compliance assessment.
- Controlled infrastructure changes and deployment approvals.

## To Be Architecture

```mermaid
%%{init: {"theme":"base","flowchart":{"nodeSpacing":15,"rankSpacing":25,"curve":"linear"},"themeVariables":{"fontSize":"16px"}}}%%
flowchart TB

    subgraph ID["01 — Identity & Trusted Access"]
        direction LR
        U["Standard User<br/>Isolated VDI"]
        P["Privileged User<br/>VDI / PAW"]
        E["Microsoft Entra ID<br/>OIDC · MFA · Conditional Access"]
    end

    IOT["Distributed IoT Devices<br/>Machine Identity · mTLS"]

    subgraph AWS["AWS Cloud — DEV — us-east-1"]

        subgraph GOV["02 — Governance & DevSecOps"]
            G["AWS Organizations · Core OU<br/>GitHub → GitHub Actions → Terraform<br/>Federated Deployment Identity"]
        end

        subgraph VPC["VPC — 10.30.0.0/16 — Multi-AZ"]

            subgraph EDGE["03 — Public Network & Security Perimeter"]
                direction LR
                WEB["Internet Gateway<br/>ALB + WAF<br/>HTTPS / WSS :443"]
                MQTT["Internet Gateway<br/>Network Load Balancer<br/>MQTTS :8883"]
            end

            subgraph SECURITY["04 — Access Enforcement"]
                direction LR
                API["API Security<br/>External Authorization<br/>Rate Limiting"]
                DEV["Device Authentication<br/>Certificate Validation"]
            end

            subgraph APP["05 — Private Application Subnets"]
                direction LR
                TB["ThingsBoard CE<br/>Monolithic Cluster<br/>EC2 · Ubuntu · Java 17<br/>AZ-A + AZ-B"]
                KAFKA["Distributed Kafka<br/>Persistent Messaging<br/>TLS Authentication"]
                TB <-->|TLS| KAFKA
            end

            subgraph DATA["06 — Private Data Subnets"]
                DB[("Amazon RDS PostgreSQL<br/>Multi-AZ<br/>Primary + Standby<br/>KMS Encryption")]
            end

            subgraph MGMT["07 — Management & Data Protection"]
                M["AWS IAM Identity Center<br/>SSM · PAM · JIT Access<br/>KMS · Secrets Manager<br/>NAT Gateways — Egress Only"]
            end
        end

        subgraph DR["08 — Disaster & Cyber Recovery"]
            B["AWS Backup<br/>Encrypted AMIs · RDS Snapshots<br/>PITR · Isolated Recovery Assets<br/>RPO 40 min · RTO 60 min"]
        end

        subgraph LOG["09 — Security Telemetry"]
            L["CloudTrail · CloudWatch · VPC Flow Logs<br/>ThingsBoard · PostgreSQL · Kafka<br/>WAF · API · VDI · PAW · KMS"]
        end
    end

    S["10 — Microsoft Sentinel<br/>SIEM / SOAR<br/>Detection · Correlation · Response"]

    U -->|HTTPS| WEB
    IOT -->|MQTTS| MQTT

    WEB --> API
    MQTT --> DEV

    API --> TB
    DEV --> TB

    TB -->|TLS 5432| DB

    TB <-.->|OIDC| E
    P -->|Federated Access| M

    G -.->|Provisioning| TB
    M -.->|Management| TB

    DB -.->|Recovery| B
    TB -.->|Recovery| B

    B ~~~ L
    L -->|Encrypted Logs| S
    E -.->|Identity Logs| S

    classDef identity fill:#EDE9FE,stroke:#7C3AED,color:#312E81
    classDef network fill:#DBEAFE,stroke:#2563EB,color:#1E3A8A
    classDef compute fill:#FFEDD5,stroke:#EA580C,color:#9A3412
    classDef data fill:#DCFCE7,stroke:#16A34A,color:#14532D
    classDef security fill:#FEE2E2,stroke:#DC2626,color:#991B1B
    classDef recovery fill:#F3E8FF,stroke:#9333EA,color:#581C87
    classDef governance fill:#F1F5F9,stroke:#64748B,color:#334155

    class U,P,E identity
    class WEB,MQTT,IOT network
    class TB,KAFKA compute
    class DB data
    class API,DEV,M,S security
    class B recovery
    class G,L governance

    style AWS fill:#FFFBEB,stroke:#D97706,stroke-width:2px
    style VPC fill:#FFFFFF,stroke:#2563EB,stroke-width:2px
    style ID fill:#F5F3FF,stroke:#7C3AED
    style GOV fill:#F8FAFC,stroke:#64748B
    style EDGE fill:#EFF6FF,stroke:#2563EB
    style SECURITY fill:#FEF2F2,stroke:#DC2626
    style APP fill:#FFF7ED,stroke:#EA580C
    style DATA fill:#F0FDF4,stroke:#16A34A
    style MGMT fill:#FEF2F2,stroke:#DC2626
    style DR fill:#FAF5FF,stroke:#9333EA
    style LOG fill:#F8FAFC,stroke:#64748B


## 🏁 Technical Acceptance Criteria

The target architecture shall be considered aligned with the business objectives when it demonstrates:

- Secure and resilient ThingsBoard CE clustering.
- Centralized human identity authentication.
- Elimination of routine local human authentication.
- Enforced trusted endpoint and privileged access requirements.
- Secure public web and IoT service exposure.
- Effective compensating controls for native application limitations.
- Mandatory encryption of sensitive information in transit and at rest.
- Centralized security monitoring through Microsoft Sentinel.
- Compliance with availability, RPO and RTO objectives.
- Validated disaster recovery and cyber recovery capabilities.
- Compliance with applicable regulatory and contractual requirements.

All architectural decisions and security controls must remain traceable to the established business objectives and strategic requirements.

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

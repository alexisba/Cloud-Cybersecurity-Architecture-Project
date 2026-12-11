```mermaid
flowchart TB

    subgraph ID["Identity & Trusted Access"]
        direction LR
        U["User / VDI"]
        E["Entra ID<br/>OIDC · MFA · CA"]
        P["Admin / VDI / PAW"]
        I["IoT Devices"]
    end

    subgraph EDGE["Public Access Layer"]
        direction LR
        ALB["ALB + WAF"]
        API["API Security"]
        NLB["NLB / MQTTS"]
    end

    subgraph AWS["AWS DEV — us-east-1 — Multi-AZ"]

        TB["ThingsBoard CE<br/>EC2 Monolithic Cluster<br/>Ubuntu / Java 17"]

        subgraph DATA["Data & Messaging"]
            direction LR
            K["Apache Kafka"]
            DB[("RDS PostgreSQL<br/>Multi-AZ")]
        end

        subgraph SEC["Security & Management"]
            direction LR
            SSM["IAM Identity Center<br/>SSM / PAM / JIT"]
            KMS["KMS / Secrets Manager"]
            NAT["NAT / IGW"]
        end

        subgraph DR["Disaster Recovery"]
            direction LR
            AMI["Encrypted AMIs"]
            SNAP["RDS Snapshots / PITR"]
        end

        subgraph LOG["Security Logging"]
            direction LR
            CT["CloudTrail"]
            CW["CloudWatch"]
            FL["VPC Flow Logs"]
        end
    end

    SIEM["Microsoft Sentinel"]

    GIT["GitHub Actions / Terraform<br/>Federated AWS Identity"]

    U -->|HTTPS 443| ALB
    E -.->|OIDC| TB
    I -->|MQTTS 8883| NLB

    ALB --> API
    API --> TB
    NLB --> TB

    P --> SSM

    TB -->|TLS| K
    TB -->|TLS 5432| DB

    TB -.-> AMI
    DB -.-> SNAP

    TB -.-> CW

    CT --> SIEM
    CW --> SIEM
    FL --> SIEM

    classDef identity fill:#EDE9FE,stroke:#7C3AED,color:#312E81
    classDef network fill:#DBEAFE,stroke:#2563EB,color:#1E3A8A
    classDef compute fill:#FFEDD5,stroke:#EA580C,color:#9A3412
    classDef data fill:#DCFCE7,stroke:#16A34A,color:#14532D
    classDef security fill:#FEE2E2,stroke:#DC2626,color:#991B1B
    classDef recovery fill:#F3E8FF,stroke:#9333EA,color:#581C87
    classDef governance fill:#F1F5F9,stroke:#64748B,color:#334155

    class U,E,P,I identity
    class ALB,NLB,NAT network
    class TB,K compute
    class DB data
    class API,SSM,KMS,SIEM security
    class AMI,SNAP recovery
    class GIT,CT,CW,FL governance

    style AWS fill:#FFFBEB,stroke:#D97706
    style ID fill:#F5F3FF,stroke:#7C3AED
    style EDGE fill:#EFF6FF,stroke:#2563EB
    style DATA fill:#F0FDF4,stroke:#16A34A
    style SEC fill:#FEF2F2,stroke:#DC2626
    style DR fill:#FAF5FF,stroke:#9333EA
    style LOG fill:#F8FAFC,stroke:#64748B

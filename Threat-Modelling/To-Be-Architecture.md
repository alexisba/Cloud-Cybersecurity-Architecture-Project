```mermaid
%%{init: {"flowchart":{"nodeSpacing":15,"rankSpacing":20,"curve":"linear","htmlLabels":true,"useMaxWidth":true},"themeVariables":{"fontSize":"12px"}}}%%
flowchart TB

    subgraph ID["Identity & Trusted Access"]
        U["User / VDI"]
        P["Admin / PAW"]
        E["Entra ID<br/>OIDC / MFA / CA"]
    end

    IOT["IoT Devices<br/>mTLS"]

    subgraph AWS["AWS DEV | us-east-1 | Multi-AZ"]

        subgraph EDGE["Public Subnets"]
            ALB["ALB + WAF<br/>HTTPS 443"]
            NLB["NLB<br/>MQTTS 8883"]
            NAT["NAT / IGW<br/>Egress"]
        end

        subgraph APP["Private Application Subnets"]
            API["API Security<br/>Authorization"]
            TB["ThingsBoard CE<br/>EC2 Cluster<br/>AZ-A / AZ-B"]
            K["Kafka<br/>TLS"]
        end

        subgraph DATA["Private Data Subnets"]
            DB[("RDS PostgreSQL<br/>Multi-AZ")]
        end

        subgraph SEC["Security & Management"]
            IAM["IAM Identity Center<br/>SSM / PAM / JIT"]
            KMS["KMS<br/>Secrets Manager"]
        end

        subgraph DR["Disaster Recovery"]
            B["AWS Backup<br/>AMI / Snapshots / PITR"]
        end

        subgraph LOG["Security Logs"]
            L["CloudTrail / CloudWatch<br/>VPC Flow Logs / App Logs"]
        end
    end

    S["Microsoft Sentinel"]

    G["GitHub Actions<br/>Terraform / AWS OIDC"]

    U --> ALB
    IOT --> NLB
    ALB --> API
    API --> TB
    NLB --> TB

    TB <-->|TLS| K
    TB <-->|TLS 5432| DB
    TB <-.-> E

    P --> IAM
    IAM -.-> TB
    KMS -.-> TB
    TB -.-> NAT

    DB -.-> B
    TB -.-> B

    TB -.-> L
    L --> S
    G -.-> TB

    classDef identity fill:#EDE9FE,stroke:#7C3AED,color:#312E81
    classDef network fill:#DBEAFE,stroke:#2563EB,color:#1E3A8A
    classDef compute fill:#FFEDD5,stroke:#EA580C,color:#9A3412
    classDef data fill:#DCFCE7,stroke:#16A34A,color:#14532D
    classDef security fill:#FEE2E2,stroke:#DC2626,color:#991B1B
    classDef recovery fill:#F3E8FF,stroke:#9333EA,color:#581C87
    classDef governance fill:#F1F5F9,stroke:#64748B,color:#334155

    class U,P,E identity
    class ALB,NLB,NAT,IOT network
    class TB,K compute
    class DB data
    class API,IAM,KMS,S security
    class B recovery
    class G,L governance

    style AWS fill:#FFFBEB,stroke:#D97706
    style ID fill:#F5F3FF,stroke:#7C3AED
    style EDGE fill:#EFF6FF,stroke:#2563EB
    style APP fill:#FFF7ED,stroke:#EA580C
    style DATA fill:#F0FDF4,stroke:#16A34A
    style SEC fill:#FEF2F2,stroke:#DC2626
    style DR fill:#FAF5FF,stroke:#9333EA
    style LOG fill:#F8FAFC,stroke:#64748B

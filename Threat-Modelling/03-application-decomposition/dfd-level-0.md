# ThingsBoard - DFD Level 0

```mermaid
flowchart LR

    %% HUMAN ACTORS
    subgraph USERS["TB01 - External Users"]
        SA["E1 - System Administrator"]
        TA["E2 - Tenant Administrator"]
        CU["E3 - Customer User"]
        API["E6 - External API Client"]
    end

    %% IOT ENVIRONMENT
    subgraph IOT["TB02 - IoT Environment"]
        DEV["E4 - IoT Devices"]
        GW["E5 - IoT Gateway"]
    end

    %% APPLICATION BOUNDARY
    subgraph AWS["TB03 - AWS Application Environment"]
        TB(["0.0 - ThingsBoard CE"])
    end

    %% IDENTITY PROVIDER
    subgraph IDP["TB04 - Identity Provider"]
        ENTRA["E7 - Microsoft Entra ID"]
    end

    %% EXTERNAL SERVICES
    subgraph EXT["TB05 - External Integrations"]
        MAIL["E8 - Email Service"]
        SMS["E9 - SMS Provider"]
        CHAT["E10 - Slack / Microsoft Teams"]
        WEBHOOK["E11 - External REST API / Webhook"]
        AI["E12 - AI Model - Optional"]
    end

    %% USER DATA FLOWS
    SA -->|"Login / Platform administration"| TB
    TB -->|"Session / System information"| SA

    TA -->|"Login / Tenant and device management"| TB
    TB -->|"Session / Tenant data / Dashboards"| TA

    CU -->|"Login / Dashboard queries / Control requests"| TB
    TB -->|"Session / Telemetry / Alarms"| CU

    %% API DATA FLOWS
    API <-->|"REST API requests / Responses / Tokens"| TB

    %% IOT DATA FLOWS
    DEV -->|"Device credentials / Telemetry / Attributes"| TB
    TB -->|"RPC commands / Shared attributes"| DEV

    GW -->|"Aggregated telemetry / Device information"| TB
    TB -->|"Commands / Configuration"| GW

    %% IDENTITY DATA FLOWS
    TB <-->|"OIDC authorization code / Tokens / Claims"| ENTRA

    %% INTEGRATION DATA FLOWS
    TB -->|"Email notifications"| MAIL
    TB -->|"SMS notifications"| SMS
    TB -->|"Alarm notifications"| CHAT
    TB -->|"Integration payloads"| WEBHOOK
    TB <-->|"Inference requests / Results"| AI

    %% STYLES
    classDef external fill:#e8eaf6,stroke:#3949ab,color:#111827
    classDef process fill:#e0f2f1,stroke:#00796b,stroke-width:3px,color:#111827
    classDef identity fill:#ede9fe,stroke:#7c3aed,color:#111827
    classDef integration fill:#fce7f3,stroke:#be185d,color:#111827
    classDef device fill:#fff3cd,stroke:#b8860b,color:#111827

    class SA,TA,CU,API external
    class DEV,GW device
    class TB process
    class ENTRA identity
    class MAIL,SMS,CHAT,WEBHOOK,AI integration

    style USERS fill:#f8fafc,stroke:#dc2626,stroke-width:2px,stroke-dasharray:6 4
    style IOT fill:#fffbeb,stroke:#dc2626,stroke-width:2px,stroke-dasharray:6 4
    style AWS fill:#f0fdfa,stroke:#dc2626,stroke-width:2px,stroke-dasharray:6 4
    style IDP fill:#faf5ff,stroke:#dc2626,stroke-width:2px,stroke-dasharray:6 4
    style EXT fill:#fdf2f8,stroke:#dc2626,stroke-width:2px,stroke-dasharray:6 4

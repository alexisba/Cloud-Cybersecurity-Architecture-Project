# ThingsBoard - DFD Level 0

```mermaid
flowchart LR

    %% EXTERNAL ENTITIES
    subgraph USERS["External Users"]
        SA["E1 - System Administrator"]
        TA["E2 - Tenant Administrator"]
        CU["E3 - Customer User"]
    end

    subgraph IOT["IoT Environment"]
        DEV["E4 - IoT Devices"]
        GW["E5 - IoT Gateway"]
    end

    API["E6 - External API Client"]

    %% APPLICATION TRUST BOUNDARY
    subgraph TB01["TB01 - AWS ThingsBoard Environment"]
        TB(["0.0 - ThingsBoard CE Platform"])
    end

    %% EXTERNAL SERVICES
    subgraph EXT["External Integration Services"]
        EMAIL["E7 - Email Service"]
        SMS["E8 - SMS Provider"]
        CHAT["E9 - Slack / Teams"]
        WEBHOOK["E10 - External API / Webhook"]
    end

    %% SYSTEM ADMINISTRATOR
    SA -->|"F01 - Local credentials / Platform configuration"| TB
    TB -->|"F02 - Authentication tokens / Platform information"| SA

    %% TENANT ADMINISTRATOR
    TA -->|"F03 - Local credentials / Management requests"| TB
    TB -->|"F04 - Authentication tokens / Tenant data"| TA

    %% CUSTOMER USER
    CU -->|"F05 - Local credentials / Dashboard requests"| TB
    TB -->|"F06 - Authentication tokens / Telemetry / Alarms"| CU

    %% IOT DEVICES
    DEV -->|"F07 - Device credentials / Telemetry / Attributes"| TB
    TB -->|"F08 - RPC commands / Shared attributes"| DEV

    %% IOT GATEWAY
    GW -->|"F09 - Gateway credentials / Aggregated telemetry"| TB
    TB -->|"F10 - Device commands / Configuration"| GW

    %% EXTERNAL API CLIENT
    API -->|"F11 - Authentication data / API requests"| TB
    TB -->|"F12 - API responses / Tokens / Entity data"| API

    %% EXTERNAL INTEGRATIONS
    TB -->|"F13 - Email notifications"| EMAIL
    TB -->|"F14 - SMS notifications"| SMS
    TB -->|"F15 - Alarm notifications"| CHAT
    TB -->|"F16 - Integration payloads"| WEBHOOK
    WEBHOOK -->|"F17 - Integration responses"| TB

    %% STYLES
    classDef external fill:#e8eaf6,stroke:#3949ab,color:#111827
    classDef process fill:#e0f2f1,stroke:#00796b,stroke-width:3px,color:#111827
    classDef integration fill:#fce7f3,stroke:#be185d,color:#111827

    class SA,TA,CU,DEV,GW,API external
    class TB process
    class EMAIL,SMS,CHAT,WEBHOOK integration

    style TB01 fill:#f0fdfa,stroke:#dc2626,stroke-width:2px,stroke-dasharray:6 4
    style USERS fill:#f8fafc,stroke:#94a3b8
    style IOT fill:#f8fafc,stroke:#94a3b8
    style EXT fill:#fdf2f8,stroke:#94a3b8

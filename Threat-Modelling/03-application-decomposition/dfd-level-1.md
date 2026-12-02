# ThingsBoard - DFD Level 1

```mermaid
flowchart TB

    subgraph USERS["TB01 - External Users"]
        U["E1 - System Admin<br/>E2 - Tenant Admin<br/>E3 - Customer User<br/>E6 - API Client"]
    end

    subgraph IDP["TB04 - Identity Provider"]
        ENTRA["E7 - Microsoft Entra ID"]
    end

    subgraph APP["TB03 - ThingsBoard CE"]

        P1(["1.0<br/>Identity and Access Management"])

        P2(["2.0<br/>Tenant and Entity Management"])

        P3(["3.0<br/>Dashboards and REST API"])

        P4(["4.0<br/>Device Communication"])

        P5(["5.0<br/>Queue and Rule Engine"])

        P6(["6.0<br/>Alarm and Notification Management"])

    end

    subgraph IOT["TB02 - IoT Environment"]
        DEV["E4 - IoT Devices<br/>E5 - IoT Gateway"]
    end

    subgraph DB["TB06 - RDS PostgreSQL"]
        D1[("D1 - Identities and Permissions")]
        D2[("D2 - Entities and Configuration")]
        D3[("D3 - Telemetry and Events")]
    end

    subgraph EXT["TB05 - External Integrations"]
        SVC["E8 - Email<br/>E9 - SMS<br/>E10 - Slack / Teams<br/>E11 - Webhooks<br/>E12 - AI Model"]
    end

    U <-->|Credentials / Sessions| P1
    ENTRA <-->|OIDC / Tokens| P1

    P1 -->|Identity context| P2
    P1 -->|Authorized session| P3

    P2 <-->|Entity records| D2
    P1 <-->|Identity records| D1

    U <-->|Requests / Responses| P3
    P3 <-->|Management requests| P2
    P3 <-->|Telemetry / Alarms| D3

    DEV <-->|Telemetry / RPC| P4
    P4 <-->|Device credentials| D2
    P3 -->|Control requests| P4

    P4 -->|Authenticated messages| P5
    P5 <-->|Rule configuration| D2
    P5 -->|Processed telemetry| D3
    P5 -->|Alarm events| P6

    P6 <-->|Alarm records| D3
    P6 -->|Notifications| SVC
    P5 <-->|Integration data| SVC

    classDef external fill:#e8eaf6,stroke:#3949ab,color:#111827
    classDef process fill:#e0f2f1,stroke:#00796b,color:#111827
    classDef datastore fill:#fff3cd,stroke:#b8860b,color:#111827
    classDef identity fill:#ede9fe,stroke:#7c3aed,color:#111827
    classDef integration fill:#fce7f3,stroke:#be185d,color:#111827

    class U,DEV external
    class P1,P2,P3,P4,P5,P6 process
    class D1,D2,D3 datastore
    class ENTRA identity
    class SVC integration

    style USERS fill:#f8fafc,stroke:#dc2626,stroke-dasharray:6 4
    style IOT fill:#fffbeb,stroke:#dc2626,stroke-dasharray:6 4
    style APP fill:#f0fdfa,stroke:#dc2626,stroke-dasharray:6 4
    style IDP fill:#faf5ff,stroke:#dc2626,stroke-dasharray:6 4
    style DB fill:#fffbeb,stroke:#dc2626,stroke-dasharray:6 4
    style EXT fill:#fdf2f8,stroke:#dc2626,stroke-dasharray:6 4

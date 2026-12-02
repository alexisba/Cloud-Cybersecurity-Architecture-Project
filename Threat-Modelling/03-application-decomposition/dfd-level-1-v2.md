# ThingsBoard - DFD Level 1

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontSize":"16px"},"flowchart":{"nodeSpacing":25,"rankSpacing":40,"curve":"linear"}}}%%

flowchart TB

    %% EXTERNAL ENTITIES
    SA["E1 - System Admin"]
    TA["E2 - Tenant Admin"]
    CU["E3 - Customer User"]
    API["E6 - API Client"]

    %% APPLICATION TRUST BOUNDARY
    subgraph APP["TB01 - ThingsBoard CE / EC2"]

        P1(["1.0 Authentication"])
        P2(["2.0 API and Authorization"])
        P3(["3.0 Entity Management"])
        P4(["4.0 Telemetry and RPC"])
        P5(["5.0 Rule Engine and Alarms"])
        P6(["6.0 Dashboards"])

        P1 -->|"JWT / Identity"| P2
        P2 <-->|"CRUD operations"| P3
        P2 <-->|"Queries / Commands"| P4
        P2 <-->|"Dashboard requests"| P6
        P4 -->|"Queued telemetry"| P5
        P5 -->|"Events / Alarms"| P6
        P5 -->|"Device commands"| P4

    end

    %% DATA STORE TRUST BOUNDARY
    subgraph DB["TB02 - RDS PostgreSQL"]

        D1[("D1 - Users and Roles")]
        D2[("D2 - Entities and Credentials")]
        D3[("D3 - Telemetry and Alarms")]
        D4[("D4 - Configurations and Audit")]

    end

    %% IOT ENTITIES
    DEV["E4 - IoT Devices"]
    GW["E5 - IoT Gateway"]

    %% EXTERNAL SERVICES
    subgraph EXT["External Services"]
        EMAIL["E7 - Email"]
        SMS["E8 - SMS"]
        CHAT["E9 - Slack / Teams"]
        WEB["E10 - Webhook"]
    end

    %% USER FLOWS
    SA <-->|"Login / JWT"| P1
    TA <-->|"Login / JWT"| P1
    CU <-->|"Login / JWT"| P1
    API <-->|"Login / JWT"| P1

    SA <-->|"Platform data"| P2
    TA <-->|"Tenant data"| P2
    CU <-->|"Customer data"| P2
    API <-->|"REST requests / responses"| P2

    %% DATABASE FLOWS
    P1 <-->|"User records"| D1
    P2 <-->|"Roles / Permissions"| D1
    P3 <-->|"Entity records"| D2
    P4 <-->|"Device credentials"| D2
    P5 <-->|"Telemetry / Alarms"| D3
    P5 <-->|"Rule chains"| D4
    P6 <-->|"Dashboard configuration"| D4
    P6 -->|"Entity queries"| D2
    D2 -->|"Entity data"| P6
    P6 -->|"Telemetry queries"| D3
    D3 -->|"Telemetry data"| P6
    P2 -->|"Audit events"| D4

    %% IOT FLOWS
    DEV <-->|"Telemetry / RPC"| P4
    GW <-->|"Telemetry / RPC"| P4

    %% NOTIFICATIONS
    P5 -->|"Notifications"| EMAIL
    P5 -->|"Notifications"| SMS
    P5 -->|"Notifications"| CHAT
    P5 <-->|"Integration data"| WEB

    %% STYLES
    classDef entity fill:#e8eaf6,stroke:#3949ab,color:#111827
    classDef process fill:#e0f2f1,stroke:#00796b,color:#111827
    classDef store fill:#fff3cd,stroke:#b8860b,color:#111827
    classDef external fill:#f3e8ff,stroke:#9333ea,color:#111827

    class SA,TA,CU,API,DEV,GW entity
    class P1,P2,P3,P4,P5,P6 process
    class D1,D2,D3,D4 store
    class EMAIL,SMS,CHAT,WEB external

    style APP fill:#f0fdfa,stroke:#dc2626,stroke-width:2px,stroke-dasharray:6 4
    style DB fill:#fffbeb,stroke:#dc2626,stroke-width:2px,stroke-dasharray:6 4
    style EXT fill:#faf5ff,stroke:#9333ea,stroke-dasharray:6 4

```mermaid
flowchart LR

    %% EXTERNAL USERS
    subgraph USERS["TB01 - External Users"]
        direction TB
        SA["E1 - System Administrator"]
        TA["E2 - Tenant Administrator"]
        CU["E3 - Customer User"]
        API["E6 - External API Client"]
    end

    %% IOT ENVIRONMENT
    subgraph IOT["TB02 - IoT Environment"]
        direction TB
        DEV["E4 - IoT Devices"]
        GW["E5 - IoT Gateway"]
    end

    %% IDENTITY PROVIDER
    subgraph IDP["TB04 - Identity Provider"]
        ENTRA["E7 - Microsoft Entra ID"]
    end

    %% AWS ENVIRONMENT
    subgraph AWS["TB03 - AWS Application Environment"]

        %% THINGSBOARD APPLICATION
        subgraph APP["ThingsBoard CE - Amazon EC2"]

            subgraph IAM["Identity and Access Management"]
                P1(["1.0 Authentication and Session Management"])
                P2(["2.0 Authorization and Tenant Isolation"])
            end

            subgraph MGMT["Resource Management"]
                P3(["3.0 Tenant and Customer Management"])
                P4(["4.0 Device and Asset Management"])
            end

            subgraph DATA["IoT Data Processing"]
                P5(["5.0 Telemetry Ingestion and Device Authentication"])
                P6(["6.0 Message Queue"])
                P7(["7.0 Rule Engine"])
                P8(["8.0 Alarm and Notification Management"])
            end

            subgraph ACCESS["Application Services"]
                P9(["9.0 Dashboard and Visualization"])
                P10(["10.0 REST API and WebSocket Management"])
                P11(["11.0 RPC and Device Command Management"])
            end

        end

        %% DATABASE
        subgraph DB["TB06 - Amazon RDS PostgreSQL"]
            direction TB
            D1[("D1 - Users and Authentication Data")]
            D2[("D2 - Tenants / Customers / Permissions")]
            D3[("D3 - Devices / Assets / Credentials")]
            D4[("D4 - Telemetry and Attributes")]
            D5[("D5 - Rule Chains and Configurations")]
            D6[("D6 - Alarms and Events")]
            D7[("D7 - Dashboard Configurations")]
            D8[("D8 - Audit Logs")]
        end

    end

    %% EXTERNAL INTEGRATIONS
    subgraph EXT["TB05 - External Integrations"]
        direction TB
        MAIL["E8 - Email Service"]
        SMS["E9 - SMS Provider"]
        CHAT["E10 - Slack / Microsoft Teams"]
        WEBHOOK["E11 - External REST API / Webhook"]
        AI["E12 - AI Model - Optional"]
    end

    %% AUTHENTICATION
    SA -->|"F01 - Login request"| P1
    TA -->|"F02 - Login request"| P1
    CU -->|"F03 - Login request"| P1

    P1 <-->|"F04 - OIDC code / Tokens / Claims"| ENTRA
    P1 <-->|"F05 - User identity"| D1
    P1 -->|"F06 - Authenticated identity"| P2

    %% AUTHORIZATION
    P2 <-->|"F07 - Roles / Tenant context"| D2
    P2 -->|"F08 - Authorized administration"| P3
    P2 -->|"F09 - Authorized device operations"| P4
    P2 -->|"F10 - Authorized dashboard access"| P9
    P2 -->|"F11 - Authorized API operations"| P10
    P2 -->|"F12 - Authorized RPC operations"| P11

    %% RESOURCE MANAGEMENT
    P3 <-->|"F13 - Tenant / Customer records"| D2
    P3 <-->|"F14 - User provisioning"| D1
    P4 <-->|"F15 - Devices / Assets / Credentials"| D3

    %% IOT TELEMETRY
    DEV <-->|"F16 - Telemetry / Attributes / Commands"| P5
    GW <-->|"F17 - Aggregated telemetry / Commands"| P5
    P5 <-->|"F18 - Device credential validation"| D3
    P5 -->|"F19 - Authenticated telemetry"| P6

    %% RULE ENGINE
    P6 -->|"F20 - Queued messages"| P7
    P7 <-->|"F21 - Rule chain configurations"| D5
    P7 -->|"F22 - Processed telemetry"| D4
    P7 -->|"F23 - Alarm conditions"| P8
    P7 -->|"F24 - Integration payloads"| WEBHOOK
    P7 <-->|"F25 - Inference requests / Results"| AI

    %% ALARMS AND NOTIFICATIONS
    P8 <-->|"F26 - Alarm status / History"| D6
    P8 -->|"F27 - Email notifications"| MAIL
    P8 -->|"F28 - SMS notifications"| SMS
    P8 -->|"F29 - Messaging notifications"| CHAT

    %% DASHBOARDS
    D3 -->|"F30 - Device and asset relationships"| P9
    D4 -->|"F31 - Current and historical telemetry"| P9
    D6 -->|"F32 - Active and historical alarms"| P9
    P9 <-->|"F33 - Dashboard configurations"| D7

    P9 -->|"F34 - System information"| SA
    P9 -->|"F35 - Tenant dashboards"| TA
    P9 -->|"F36 - Customer dashboards"| CU

    %% REST API AND WEBSOCKETS
    API <-->|"F37 - REST requests / Responses / Tokens"| P10
    P10 <-->|"F38 - Authorization context"| P2
    P10 <-->|"F39 - Tenant operations"| P3
    P10 <-->|"F40 - Device and asset operations"| P4
    P10 <-->|"F41 - Dashboard and telemetry queries"| P9
    P10 <-->|"F42 - RPC requests / Responses"| P11

    %% REMOTE PROCEDURE CALLS
    P9 -->|"F43 - Dashboard control requests"| P11
    P11 -->|"F44 - Device commands"| P5
    P5 -->|"F45 - Command responses"| P11

    %% AUDIT LOGGING
    P1 -->|"F46 - Authentication events"| D8
    P3 -->|"F47 - Administrative events"| D8
    P4 -->|"F48 - Device management events"| D8
    P10 -->|"F49 - Auditable API operations"| D8

    %% USER INTERACTIONS
    P1 -->|"F50 - Session / Authentication result"| SA
    P1 -->|"F51 - Session / Authentication result"| TA
    P1 -->|"F52 - Session / Authentication result"| CU

    SA -->|"F53 - Platform administration"| P10
    TA -->|"F54 - Tenant and device management"| P10
    CU -->|"F55 - Dashboard queries / Control requests"| P10

    %% COMPONENT STYLES
    classDef external fill:#e8eaf6,stroke:#3949ab,color:#111827
    classDef process fill:#e0f2f1,stroke:#00796b,stroke-width:2px,color:#111827
    classDef datastore fill:#fff3cd,stroke:#b8860b,color:#111827
    classDef identity fill:#ede9fe,stroke:#7c3aed,color:#111827
    classDef integration fill:#fce7f3,stroke:#be185d,color:#111827
    classDef device fill:#fff3cd,stroke:#b8860b,color:#111827

    class SA,TA,CU,API external
    class DEV,GW device
    class ENTRA identity
    class MAIL,SMS,CHAT,WEBHOOK,AI integration
    class P1,P2,P3,P4,P5,P6,P7,P8,P9,P10,P11 process
    class D1,D2,D3,D4,D5,D6,D7,D8 datastore

    %% TRUST BOUNDARY STYLES
    style USERS fill:#f8fafc,stroke:#dc2626,stroke-width:2px,stroke-dasharray:6 4
    style IOT fill:#fffbeb,stroke:#dc2626,stroke-width:2px,stroke-dasharray:6 4
    style AWS fill:#f0fdfa,stroke:#dc2626,stroke-width:2px,stroke-dasharray:6 4
    style IDP fill:#faf5ff,stroke:#dc2626,stroke-width:2px,stroke-dasharray:6 4
    style EXT fill:#fdf2f8,stroke:#dc2626,stroke-width:2px,stroke-dasharray:6 4
    style DB fill:#fffbeb,stroke:#dc2626,stroke-width:2px,stroke-dasharray:6 4

    %% INTERNAL FUNCTIONAL GROUPS
    style APP fill:#f8fafc,stroke:#00796b,stroke-width:2px
    style IAM fill:#eef2ff,stroke:#6366f1
    style MGMT fill:#ecfdf5,stroke:#059669
    style DATA fill:#fff7ed,stroke:#d97706
    style ACCESS fill:#faf5ff,stroke:#9333ea

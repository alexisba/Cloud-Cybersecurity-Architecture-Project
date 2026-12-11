# ThingsBoard - DFD Level 1

```mermaid

flowchart TB

    %% EXTERNAL ENTITIES

    subgraph TB01["TB01 - External Users"]
        U["E1 - System Admin<br/>E2 - Tenant Admin<br/>E3 - Customer User<br/>E6 - API Client"]
    end

    subgraph TB02["TB02 - IoT Environment"]
        IOT["E4 - IoT Devices<br/>E5 - IoT Gateway"]
    end

    %% APPLICATION PROCESSES

    subgraph TB03["TB03 - ThingsBoard CE"]

        P1(["1.0<br/>Identity and<br/>Access Management"])

        P2(["2.0<br/>Tenant, Customer<br/>and Asset Management"])

        P3(["3.0<br/>Dashboards and<br/>REST API"])

        P4(["4.0<br/>Telemetry and<br/>RPC Management"])

        P5(["5.0<br/>Rule Engine and<br/>Alarm Management"])

        P1 -->|"Authorized session"| P3
        P3 <-->|"Management requests"| P2
        P3 <-->|"Telemetry / Control"| P4
        P4 <-->|"Messages / Commands"| P5
    end

    %% DATA STORES

    subgraph TB04["TB04 - RDS PostgreSQL"]

        D1[("D1<br/>Users and Roles")]

        D2[("D2<br/>Entities and<br/>Device Credentials")]

        D3[("D3<br/>Telemetry and Alarms")]

        D4[("D4<br/>Configurations<br/>and Audit Logs")]
    end

    %% EXTERNAL INTEGRATIONS

    subgraph TB05["TB05 - External Services"]
        SVC["E7 - Email<br/>E8 - SMS<br/>E9 - Slack / Teams<br/>E10 - Webhooks"]
    end

    %% EXTERNAL DATA FLOWS

    U <-->|"Credentials / JWT"| P1
    U <-->|"Requests / Responses"| P3

    IOT <-->|"Telemetry / RPC"| P4

    %% DATABASE DATA FLOWS

    P1 <-->|"Local user records"| D1
    P2 <-->|"Users / Roles"| D1
    P2 <-->|"Entity records"| D2
    P4 <-->|"Device credentials"| D2
    P5 <-->|"Telemetry / Alarms"| D3
    P3 <-->|"Dashboard data"| D3
    P3 <-->|"Configuration / Audit"| D4
    P5 <-->|"Rule chains"| D4

    %% INTEGRATION FLOWS

    P5 <-->|"Integration data"| SVC

    %% STYLING

    classDef entity fill:#E8EAF6,stroke:#6366F1,color:#111827
    classDef process fill:#E0F2F1,stroke:#00897B,color:#111827
    classDef store fill:#FFF3CD,stroke:#B8860B,color:#111827
    classDef service fill:#F3E8FF,stroke:#9333EA,color:#111827

    class U,IOT entity
    class P1,P2,P3,P4,P5 process
    class D1,D2,D3,D4 store
    class SVC service

    style TB01 fill:#F8FAFC,stroke:#EF4444,stroke-dasharray:5 5
    style TB02 fill:#FFFBEB,stroke:#EF4444,stroke-dasharray:5 5
    style TB03 fill:#F0FDFA,stroke:#EF4444,stroke-dasharray:5 5
    style TB04 fill:#FFFBEB,stroke:#EF4444,stroke-dasharray:5 5
    style TB05 fill:#FAF5FF,stroke:#EF4444,stroke-dasharray:5 5

# Cloud Cybersecurity Architecture Project
Practical cloud security project for practitioners using personal cloud accounts; covering architecture workflows and ways to strengthen PASTA and STRIDE threat modeling.

The project will be organized in the below way to cover most of the topics related with DevSecOps, IaC, Threat Modeling, Cloud Security Architecture, Resilience & DR and finally Performance & Cost Optimization.

## 🗺️ Project Roadmap

**✅ Phase 1 — Application and Infrastructure Baseline**<br>
- AWS Terraform infrastructure building (VPC, Subnets, Routing tables, Security Groups, NAT Gateway, IGW, EC2 instance and RDS for PostgreSQL)
- ThingsBoard deployment, PostgreSQL,
- Microsoft Entra ID OIDC Integration, multi-tenancy, 160 IoT devices and synthetic telemetry.

**🖥️ Phase 2 — Complete Business and Technology Scope**<br>
Functional authorization validation, business processes, user profiles, VDI and endpoint requirements. Determine which components must be included in threat modelling.

**🛡️ Phase 3 — PASTA Threat Modelling**<br>
Seven PASTA stages, STRIDE threat identification, attack surface analysis, existing control assessment and risk analysis.

**📐 Phase 4 — To-Be Security Architecture**<br>
Risk treatment, security requirements, control selection,architecture decisions and residual risk.

**🔐 Phase 5 — Security Control Implementation**<br>
Implement justified security controls, potentially including:

- Multi-Factor Authentication (MFA)
- Conditional Access
- Microsoft Intune
- Mutual TLS (mTLS)
- Secrets management
- Centralized security logging
- Least privilege access

**🗄️ Phase 6 — Resilience and Disaster Recovery**<br>
Business continuity requirements, RTO, RPO, high availability, recovery procedures and resilience testing.

**📋 Phase 7 — Security Assurance**<br>
Validate implemented security controls, reassess risks,evaluate control effectiveness and document residual risk.

**📊 Phase 8 — Performance and Cost Optimization**<br>
Capacity planning, infrastructure rightsizing, database optimization, performance benchmarking and FinOps.

**Architecture Principle**<br>
Security controls must be driven by business requirements, threat modelling and risk analysis rather than technology availability. PASTA will drive security architecture decisions instead of being used retrospectively to justify them.


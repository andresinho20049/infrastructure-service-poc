[![pt-br](https://img.shields.io/badge/lang-pt--br-green.svg)](README.pt-br.md)

# 📚 Documentation Portal: Integration Service
Welcome to the intelligence hub of the **Integration Service** project. This repository adopts a **Domain-Oriented Modular Monorepo** strategy, ensuring that the technical infrastructure and business rules evolve in a cohesive, scalable, and secure manner.

> **Objective:** To meet the requirements of high availability, progressive security, and decoupling (Telefónica RFP Chapters 2, 5, and 11).

## 🗺️ Ecosystem Overview

The project is divided into four main layers that separate platform concerns from business verticals:
1. **Infrastructure Core:** Authentication (OAuth2), Service Discovery, and Gateway.
2. **Business Products (Services):** Specialized microservices (e.g., Cost Management - PCM).
3. **User Interface (UI):** Consumption portals and dashboards.
4. **Operations:** Infrastructure automation (K8s/Terraform) and CI/CD.

## 📖 Documentation Summary
Navigate through the modules below to understand different perspectives of the system:

### 🎯 01. Business Vision (The "Why")
* **[Business Case](./01-business/en/business-case.md):** The problem we are solving, POC objectives, and success KPIs.
* **[Glossary of Terms](./01-business/en/glossario.md):** Ubiquitous Language definitions to align IT and Business.
* **[User Stories](./01-business/en/user-stories.md):** Detailed functional requirements from the user's perspective.

### 🏗️ 02. Architecture and Decisions (The "How")
* **[Solution Diagrams](./02-architecture/diagrams/):** C4 Modeling (Context, Containers, Components) and sequence flows.
* **[Record of Decisions (ADRs)](./02-architecture/adr/):** 
* [ADR 0001: Modular Monorepo Strategy](./02-architecture/adr/0001-structure-strategy.md) 
* [ADR 0002: Security and Auth Strategy](./02-architecture/adr/0002-auth-strategy.md) 
* [ADR 0003: Mix GraphQL & REST](./02-architecture/adr/0003-graphql-rest.md) 
* [ADR 0004: Quarkus Consumer](./02-architecture/adr/0004-quarkus-consumer-strategy.md) 
* [ADR 0005: Deployment Orchestration Manager](./02-architecture/adr/0005-deployment-orchestration-service.md)
* **[Security Model](./02-architecture/security-model.md):** Detailing of Scopes, JWT, Roles, and OAuth2 flow.

## 🔌 03. API and Integrations (Contracts)
* **[GraphQL Schema](./03-api/graphql-schema.graphql):** Definition of the data mesh for dynamic queries.
* **[OpenAPI / Swagger](./03-api/openapi-spec.yaml):** Specification of the remaining REST endpoints.

### 🚀 04. Operations and Developer Experience
* **[Local Setup Guide](./04-operations/setup-guide.md):** How to run the complete ecosystem via Docker Compose.
* **[Deployment Guide](./04-operations/deployment.md):** Explanation of CI/CD pipelines and environments (K8s).
* **[Postman / Insomnia](./04-operations/postman-insomnia/):** Collections ready to test the integration and the Gateway.

## 🛠️ Technological Pillars

| Component | Main Technology | Role in the Ecosystem |
| :--- | :--- | :--- |
| **Identity Provider** | Spring Authorization Server | Identity management and JWT issuance. |
| **API Gateway** | Spring Cloud Gateway | Centralized security and routing. | | **Query Engine** | Spring Boot + GraphQL | Flexible data interface for PCM. |
| **Event Consumer** | Quarkus | High-performance message processing. |
| **Service Discovery** | Netflix Eureka | Dynamic discovery of service instances. |

## Technical benefits for scaled teams:
* **Decoupled development lifecycles:** Teams can iterate on business logic within the `services/` directory without relying on the `core/` infrastructure. This minimizes system-breaking refactoring and reduces contention over pull requests.
* **Plug-and-play domain expansion:** New teams can initialize a [new-microservice] using pre-configured IAM and Service Discovery templates, ensuring that zero-trust security and observability are inherited by default.
* **Architectural Polyglot and Flexibility:** By separating the read layer (pcm-spring-graphql) from the write layer (pcm-quarkus-consumer), different teams can choose the ideal stack (Spring or Quarkus) for specific performance requirements within the same business domain.
* **Infrastructure as Code (IaC) Governance:** Centralized `.k8s/` and `.github/` directories allow a dedicated DevOps/SRE team to manage global deployment standards and security patches across all services simultaneously.
* **Local Developer Autonomy:** The root docker-compose.yaml file provides a "Satellite Environment," allowing developers to build the entire ecosystem locally, ensuring high-fidelity testing before pushing to the shared CI/CD pipeline.

## 🤝 Contribution and Governance
This project follows the **Vertical and Platform Squads** model:
* Changes to the `/infrastructure` folder require approval from the **Architecture/Platform** team.
* New services must be created within `/services` following the standard defined in `ADR-0001`.

**Last Updated:** March 2026
**Project Status:** POC in Development
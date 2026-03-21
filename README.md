# Integration Service: CHG Management Ecosystem 🚀

This project is a **Solution Demonstration (POC)** developed for the Telefónica RFP (Block II). It validates a distributed, event-driven ecosystem for **Technical Change Management (CHG)** and deployment orchestration, built on a high-velocity multi-squad architectural model.


## 🏗 Architecture Overview
The system follows a **Domain-Oriented Modular Monorepo** strategy. This ensures that Platform Engineering (Infrastructure) and Product Domains (Business Services) evolve at different paces while maintaining a unified security contract.

## Core Components:
- **[Authorization Server](/infrastructure/authorization-server/README.md):** The IAM (Identity & Access Management) hub. It centralizes security logic, preventing "security silos" across microservices.
- **[OAuth2 Gateway](/infrastructure/oauth2-client-gateway/README.md):** Acts as the single entry point. It implements the **BFF (Backend For Frontend)** pattern, handling session management and routing.
- **[Discovery Service](/infrastructure/discovery-service/README.md):** Service Registry (Eureka) providing dynamic load balancing and fault tolerance.
- **[Resource Servers (Business Services)](/services/README.md):** Agnostic to security implementation, these services focus 100% on business rules (e.g., Change Management, Cost Tracking).
- **[UI Integration Hub](/ui/README.md):** A decoupled Next.js portal that consumes the ecosystem via the secure Gateway.
    

## ⚖️ ADR 0001: Strategic Alignment
Our repository structure is a direct response to **Telefónica RFP Chapters 2, 5, 11, and 16**.
|**Strategic Pillar**|**Implementation Benefit**|
|---|---|
|**Plug & Play Development**|New services inherit OAuth2/JWT and Discovery automatically, accelerating _Time-to-Market_.|
|**Squad Scalability**|Infrastructure and Business folders have distinct lifecycles, allowing "Two-Pizza Teams" to own specific domains.|
|**Controlled Polyglotism**|Supports Spring Boot (GraphQL/Queries) and Quarkus (EDA/High-performance consumers) in the same domain.|
|**RFP Compliance**|Centralized logging and Correlation IDs via Gateway meet strict audit and traceability requirements.|


## 🛠 Technology Stack
- **Backend:** Java 17, Spring Boot 3.4.2, Quarkus, Spring Cloud Gateway, Hibernate.
- **API/Data:** GraphQL, REST, PostgreSQL 17.
- **Security:** OAuth2, OpenID Connect (OIDC), JWT, RBAC.
- **Frontend:** Node.js 23, Next.js 15.1, React 19, TypeScript.
- **Infrastructure:** Docker, Kubernetes (Kustomize), GitHub Actions.
    

## 🚀 Getting Started
To orchestrate the entire ecosystem (Infrastructure + Services) locally:

1. **Clone the repository:**
    ```bash
    git clone https://github.com/andresinho20049/infrastructure-service-poc
    ```
    
2. **Environment Setup:**
    Rename `.env.example` to `.env` in the root folder and adjust your credentials.
    
3. **Execution:**
    ```bash
    docker compose --env-file=./.env up -d
    ```
    _Note: Access the Web Portal at `http://localhost:3000` once the containers are healthy._
    

## 🔐 Security and Compliance
## The BFF (Backend For Frontend) Flow
To protect the Technical Change (CHG) data, we implement a secure authentication flow:
1. **Challenge:** User accesses `/login`; UI fallbacks to Gateway.
2. **Identity:** Gateway redirects to **Authorization Server** (OIDC Flow).
3. **Handshake:** Upon success, the Auth Server issues tokens; Gateway exchanges them for a **Secure Session Cookie**.
4. **Protection:** Downstream Resource Servers never expose credentials; they only validate JWTs signed by the Auth Server.
    

## 📈 Business Value & Scalability
- **Decoupled Evolution:** Business logic in `/services` is physically separated from `/infrastructure`, preventing technical debt from stalling product features.
- **Operational Agility:** The structure allows a smooth transition to a **Multi-repo** model if a specific domain reaches high maturity.
- **Cost Efficiency:** Horizontal scaling allows the Contratante to scale only the necessary "Vertical Slices" (e.g., scaling the Consumer during peak deploy windows).
    

## 📚 Documentation Structure
Detailed documentation is organized as follows:
- **01-Business**: Logic, CHG Business Case, and Glossary.
- **02-Architecture**: Technical Design, ADRs, and C4 Diagrams.
- **03-API**: GraphQL Schemas and OpenAPI definitions.
- **04-Operations**: K8s Deployment and Setup guides.

### Select your preferred language:
- [🇺🇸 English Version](.docs/README.md)
- [🇧🇷 Versão em Português](.docs/README.pt-br.md)


**Developed by** [Andresinho20049](https://github.com/andresinho20049/) | **CHG Integration Service POC**

[Go Back to Top](#integration-service-chg-management-ecosystem-)
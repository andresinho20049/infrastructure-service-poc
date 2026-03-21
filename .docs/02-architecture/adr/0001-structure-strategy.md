[to go back](/.docs/README.md)

# ADR 0001: Repository Structure Strategy (Modular Monorepo)

## Status
Accepted (Proposed)

## Context
To meet Telefónica's highly complex requirements (RFP Chapters 2 and 5), the project must balance the agility of a POC with an architecture that supports multiple business domains and rigorous security. The folder structure needs to reflect the technical decoupling decided in **ADR 0002 (Security & Microservices)**, allowing the cross-functional infrastructure and business services to evolve at different paces.

## Decision
We adopted a **Domain-Oriented Modular Monorepo**. The structure organizes assets into layers of responsibility, ensuring that the security infrastructure (Auth/Gateway) is physically separated from the business logic.

### Layered Organization:
1. **`.docs/`**: Centralizes the business vision and architectural decisions (Single Source of Truth).
2. **`infrastructure/`**: Contains the Technical Core (Authorization Server, Discovery Service, Gateway). It is the foundation that enables "Progressive Security".
3. **`services/`**: Houses the business products (e.g., `project-cost-manager`). Each service is an independent "Resource Server".
4. **`ui/`**: Decoupled front-ends that consume the ecosystem via Gateway.

## Consequences and Strategic Alignment

### 1. Development Scale (Plug and Play)
* **Infrastructure Inheritance:** Thanks to the separation in the `infrastructure/` folder, a new service in `services/` is already integrated with **OAuth2/JWT** and **Service Discovery**. The developer focuses 100% on the business logic, accelerating the *Time-to-Market* of new products.
* **Controlled Polyglotism:** The structure allows `pcm-spring-graphql` and `pcm-quarkus-consumer` to coexist in the same business domain, using different technologies for specific purposes (Query vs. Event Processing).

### 2. Management and Team (Squad) Scalability
* **Fault Isolation and Deployment:** Although residing in the same repo, the `infrastructure/` and `services/` folders have distinct lifecycles. A change in the Gateway does not require rebuilding the business services.
* **Smooth Transition to Multi-repo:** If a squad reaches maturity or critical size (Two-Pizza Team), any subfolder of `services/` can be extracted to its own repository without breaking the centralized authentication strategy, as the security contract is guaranteed by the `Authorization Server`.
* **Ownership Division:** Facilitates governance. Platform Squads manage the "Core" (`infrastructure/`), while Vertical Squads manage their respective "Products" (`services/`).

### 3. RFP Compliance (Security and Observability)
* **Centralized Security (ADR 0002):** The folder structure reinforces the decision to keep the `authorization-server` isolated, ensuring that no microservice implements custom security logic (avoiding security silos).
* **Traceability:** Centralizing the Gateway in the infrastructure folder allows for the implementation of global Log filters and Correlation IDs, meeting Telefónica's diagnostic and audit requirements.

### 4. Ease of Onboarding and POC
* **Development Environment:** The `docker-compose.yaml` in the root orchestrates both the infrastructure and services, allowing new developers to simulate the complex production environment in a simplified way on their local machines.
References
* **ADR 0002:** Microservices Technical Solution and Centralized Security.
* **Telefónica RFP:** Chapters 5 (Decoupling), 11 (Security), and 16 (Scalability).
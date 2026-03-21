[to go back](/.docs/README.md)

# ADR 0002: Microservices Technical Solution and Centralized Security

## Status
Accepted (Proposed)

## Context
The CLIENT (Telefónica) requires a highly complex technical solution that supports multiple business domains, stringent security requirements, and continuous evolution (RFP Chapter 2). The application must demonstrate maturity in distributed and event-driven architecture (EDA), ensuring low coupling and high cohesion (RFP Chapters 5 and 6).

## Architectural Decision
We opted for a microservices architecture based on **Spring Cloud**, using an infrastructure ecosystem decoupled from the business code:
1. **API Gateway (Spring Cloud Gateway):** Single point of entry with security filters and logs.
2. **Service Discovery (Eureka):** Dynamic instance registration for horizontal scalability.
3. **Authorization Server (OAuth2/JWT):** Centralization of identity, allowing modular exchange (e.g., Keycloak).
4. **Resource Servers (Microservices):** Protected business layer that does not implement internal security logic.

## Justification and Advantages (Related to the RFP)
### 1. Decoupling and Cohesion (RFP Chapter 5)
* **Decision:** Total separation between Infrastructure services (`infrastructure/`) and Business services (`services/`).
* **Advantage:** Business developers focus only on the rule (e.g., Change Management), while the core security and monitoring is inherited from the infrastructure. This meets the criterion of **Clear separation of responsibilities**.

### 2. Progressive Security (RFP Chapter 11)
* **Decision:** Implementation of a centralized `Authorization Server` with JWT token validation on the Resource Servers.
* **Advantage:** Ensures compliance with **Secure Coding**. A new microservice, upon registration, is already protected without the need to manually configure security filters, reducing the surface area for human error.

### 3. Observability and Diagnostics (RFP Chapter 12)
* **Decision:** Centralization of Logs and Metrics via API Gateway.
* **Advantage:** Meets the need for **flow traceability**. As all requests pass through the Gateway, it is possible to inject correlation IDs that cross-reference logs from different services, essential for the asynchronous orchestration scenario.

### 4. Scalability and Evolution (RFP Chapter 16)
* **Decision:** Automatic registration via Discovery Service.
* **Advantage:** Allows horizontal growth and expansion of Squads. New services are integrated into the ecosystem without the need to reconfigure the Gateway routing, meeting the requirement of **ability to scale and evolve the solution**.

### 5. Event-Driven Architecture (RFP Chapter 6)
* **Decision:** Use of asynchronous consumers (e.g., `pcm-quarkus-consumer`) for processing deployments.
* **Advantage:** Ensures resilience and idempotency. The system reacts to the `DeployFinishedEvent` without blocking the main API, fulfilling the requirement of **decoupling between producers and consumers**.

## Consequences
* **Positive:** High technical standardization, ease of maintenance, and readiness for a production environment (Cloud Ready).
* **To consider:** Need for management of a more robust local ecosystem (solved via `docker-compose.yaml`).

---
**Compliance Note:** This structure fully meets items 13 (Evaluation Metrics) and 16 (Evaluation Criteria) of the Telefónica RFP, prioritizing architectural quality over the volume of functionalities.
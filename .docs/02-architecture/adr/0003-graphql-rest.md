[to go back](/.docs/README.md)

# ADR 0003: Adoption of GraphQL for Data Queries (Query Layer)

## Status
Accepted (Proposed)

## Context
The CLIENT (Telefónica) operates highly complex systems with the integration of multiple business domains and a high volume of data (RFP Chapter 2). In the Change and Cost Management (PCM) scenario, different consumers (Web Portals, Executive Dashboards, and other microservices) have distinct needs for visualizing data about the same entity. A purely REST approach could generate development bottlenecks and inefficiencies in data transmission.

## Architectural Decision
We decided to adopt **GraphQL** as the main data query layer for the `project-cost-manager` (PCM) microservice, maintaining **REST** only for synchronous and simple command operations, following the segregation of responsibilities standard.

## Justification and Advantages (Related to the RFP)

### 1. Interface Flexibility and Dynamics (RFP Chapter 8)
* **Decision:** Use the GraphQL Schema to allow the UI (`ui/hub-integration`) to define exactly what it wants to consume.
* **Advantage:** Meets the criterion of **Attention to user experience**. The frontend can evolve, adding new cards or data components without the need for the backend to create new endpoints or modify existing ones. This speeds up the delivery cycle and reduces rework.

### 2. Processing and Payload Optimization (RFP Chapter 4)
* **Decision:** Implementation of granular queries where the client requests only the necessary fields.
* **Advantage:** Avoids the problem of **"Over-fetching"** (a "fat" API return with unused data) and **"Under-fetching"** (multiple calls to assemble a view). In a corporate scenario with "high data volume" (Item 2 of the RFP), this drastically reduces bandwidth consumption and processing time on the client.

### 3. Versatility vs. Maintenance of N Endpoints (RFP Chapter 5)
* **Decision:** Replace multiple specific REST endpoints with a single GraphQL *entry point*.
* **Advantage:** In traditional REST, UI changes often require new properties in the JSON or new endpoints, generating continuous maintenance and complex versioning. With GraphQL, the **Ease of evolution and maintenance** (required in Chapter 5) is maximized, as the server exposes the capabilities and the client consumes them as needed by the business.

### 4. Ubiquitous Language and Clear Contracts (RFP Chapter 15)
* **Decision:** Documentation via Schema (SDL - Schema Definition Language).
* **Advantage:** GraphQL's Schema serves as living, typed documentation. This fulfills the requirement of **well-defined contracts** and provides a clear "architecture overview" for developers who will consume PCM data.

## Consequences
* **Positive:** Reduced coupling between Frontend and Backend; improved performance on unstable networks or mobile devices; self-generated documentation.
* **To consider:** Need to implement protection against excessively deep queries (Query Depth Limiting) to ensure stability (RFP Chapter 12).

---
**Note of Conformity:** This technical decision demonstrates the supplier's ability to "Assess the quality of technical decisions and their respective trade-offs" (RFP Item 2), opting for a modern technology that solves scalability and functional evolution problems typical of Telefónica's environment.
[to go back](/.docs/README.md)

# Glossary of Terms (Ubiquitous Language)

This document establishes the common terminology used in the POC, ensuring consistency between the CLIENT's business requirements and the technical implementation.

## 1. Business Entities
* **Technical Change (CHG):** Formal record of a change to a software component. It is the central entity of the POC (Scenario 1).
* **Technical Component:** Software asset (microservice, library, database) to which the change is applied.
* **Deployment:** The technical act of instantiating a specific version of a component in an environment. In the POC, deployment is simulated by an asynchronous event (Scenario 2).
* **Requestor:** User or system that initiates the technical change creation flow.

## 2. States and Lifecycle (CHG Status)
* **PENDING_PLANNING:** Initial state after CHG creation, awaiting technical preparation.
* **READY_FOR_DEPLOY:** State after successful validation, indicating that the `ChangePreparedEvent` event has been emitted.
* **IN_PROGRESS:** State during deployment execution.
* **COMPLETED:** Final state after successful post-deploy validation.
* **FAILED_VALIDATION:** Final state when deployment occurs but health checks fail.

## 3. Architecture and Integration Terms
* **Domain Event:** A relevant event that occurred in the business (e.g., `ChangePreparedEvent`). In our architecture, it is propagated via Kafka/RabbitMQ.
* **Synchronous Command:** Request via REST API (Request/Response) that requires immediate processing before returning to the client.
* **Event-Based Orchestration:** Flow where a service reacts to events from others without the need for direct coupling or synchronous API calls.
* **Correlation ID:** Unique identifier generated in the Gateway that tracks a transaction across multiple microservices (Spring and Quarkus) for traceability and observability.
* **Vertical Slice (Functional Slice):** Development approach that implements end-to-end functionality (UI > Backend > DB > Events), as required in item 21.1 of the tender.

## 4. Technical Infrastructure
* **Boilerplate (Core):** Set of core services (Auth, Discovery, Gateway) that provides the stable infrastructure for the execution of business services.
* **Services-Lambda (Serverless):** Microservices developed in Quarkus with a focus on low consumption and high scalability, responsible for the business logic of CHG.
* **Authorization Server:** Skeptical component responsible for issuing JWT tokens and ensuring the perimeter security of the solution.
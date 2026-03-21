[to go back](/.docs/README.md)

# User Stories: Change Management and Deployment Orchestration

This document details the functional and technical requirements of the POC, mapped directly from scenarios 21.2 and 21.3 of the CLIENT's specification.

## US01 - Creation and Preparation of Technical Change (CHG)
**ID: BUS-001 | Scenario: 21.2**

As an **Operations Analyst**, I wish to register a new Technical Change (CHG) via API or Interface, so that the system validates the data and notifies the deployment orchestrators that a new load is ready.

### Functional Acceptance Criteria:
1. **Data Input:** The system must accept `technical_component`, `description`, `change_type`, and `requester`.
2. **Validation:** Do not allow the creation of CHG without mapping an existing technical component.
3. **Persistence:** The initial state of the change must be stored as `PENDING_PLANNING`.

### Technical (Architectural) Acceptance Criteria:
1. **Synchronous Contract:** The REST API must return `201 Created` with the CHG payload and the `Location` header.
2. **Event Issuance:** After persistence (suggested Transaction Outbox pattern), the system **must** publish the `ChangePreparedEvent` event to the broker.
3. **Event Payload:** The event must contain `chg_id`, `timestamp`, `correlation_id`, and a snapshot of the technical data.
4. **Security:** The request must be rejected with `401 Unauthorized` if it does not contain a valid JWT issued by the `authorization-server`.

## US02 - Post-Deployment Orchestration and Validation
**ID: BUS-002 | Scenario: 21.3**

As an **Orchestration System**, I want to react to the completion of a deployment to conduct automatic validations and close the technical change lifecycle asynchronously.

### Functional Acceptance Criteria:
1. **Event Response:** The system must start processing immediately after consuming the `DeployFinishedEvent` event.
2. **Result Evaluation:**

- If the deployment was `SUCCESS`, run a smoke test suite (simulated).
- If the deployment was `FAILURE`, mark the CHG as `FAILED` and trigger an alert.

3. **Closure:** Update the final state of the CHG to `COMPLETED` or `FAILED_VALIDATION`.
### Technical (Architectural) Acceptance Criteria:
1. **Idempotency:** The event consumer must be able to process the same `DeployFinishedEvent` multiple times without corrupting the CHG state (verification by `chg_id` + `status`).
2. **Traceability (Observability):** Each orchestration step must generate a structured log containing the original `correlation_id` of US01.
3. **Fault Handling:** Implement a *Retry* strategy with *Exponential Backoff* for database communication failures.
4. **Exit Event:** Publish `ChangeCompletedEvent` or `ChangeFailedEvent` for notification of external systems (simulating integration with Corporate Portals).

## Definition of Done (DoR/DoD) for the POC
For these stories to be considered delivered according to the RFP, they must meet the following requirements:

| Requirement | Expected Evidence |
| :--- | :--- |
| **Architecture** | Sequence diagram demonstrating the Event-Driven flow between US01 and US02. |
| **Quality** | Unit test coverage in the domain services (Quarkus/Spring). |
| **Security** | JWT token validated by the Gateway before reaching the Lambda/Serverless service. |
| **Documentation** | OpenAPI contract (Swagger) and Event Schema (AsyncAPI/JSON Schema). |
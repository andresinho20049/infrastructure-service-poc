[to go back](/.docs/README.md)

# ADR 0005: Deployment Orchestration Manager (DOM) - Scenario 2 Strategy

## Status
**Proposed**

## Context
**Scenario 2** of the "Solution Demonstration" requires the orchestration of event-based flows after deployment execution. A component is needed that reacts to pipeline completion, validates results, and closes the Change Lifecycle (CHG) in an automated way, ensuring integrity between the infrastructure state and the governance state (Jira/ITSM).

## Decision
Create the **Deployment Orchestration Manager (DOM)** ​​microservice in the `services/deployment-orchestration-manager/` structure. It will act as a state orchestrator and pipeline tool integrator.

### Technical Details:
1. **Event-Driven Consumer:** The service will subscribe to the infrastructure event topic to process the `DeployFinishedEvent`. 2. **Adapter Architecture (Hexagonal):**
* **Jenkins/Azure Adapter:** To interpret pipeline execution metadata.
* **Jira/ServiceNow Adapter:** To automatically update the Change (CHG) status to `COMPLETED` or `FAILED`.

3. **Technology:** Implementation via **Quarkus (pcm-quarkus-consumer)** to ensure low memory consumption and fast startup (Serverless Ready), ideal for event processing.

4. **Correlation Strategy:** Use of `correlation-id` in the event header to track the Change from creation (Scenario 1) to final validation (Scenario 2). ## Justification and Advantages (RFP Compliance)

### 1. Orchestration and Resilience (RFP Chapter 6)
* **Advantage:** DOM separates deployment execution from governance updates. If Jira is down, DOM uses **Retry and Idempotence** strategies to ensure the change is updated as soon as the system stabilizes.

### 2. Governance and Integration (RFP Chapter 14)
* **Advantage:** Automates ticket closure. Upon receiving a success in Jenkins, DOM validates the deployment and communicates the `ChangeCompletedEvent`, eliminating human error in the change closure process.

### 3. Flow Observability (RFP Chapter 12)
* **Advantage:** The service will generate structured logs with the status of each post-deployment validation step, allowing a clear view for post-deployment monitoring as required in item 12 of the RFP.

## Consequences

### Positive:
* **Independent Product:** DOM is born as an off-the-shelf product for governance, and can be reused by other business domains besides PCM.
* **Total Decoupling:** The project cost manager does not need to know that Jenkins exists; it only reacts to completion events published by DOM.

### Risks:
* **Mock Complexity:** For the POC, integrations with Jira/Jenkins will be simulated via **Mock Profiles**, ensuring that the architectural flow is demonstrated without depending on real external credentials.

References
* **Telefónica RFP:** Scenario 2 (Deployment Orchestration).
* **ADR 0001:** Repository Structure Strategy.
* **ADR 0002:** Centralized Security.
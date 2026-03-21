[to go back](/.docs/README.md)

# Business Case: Technical Change Management (TCM) System

## 1. Overview
This project is a **Proof of Concept (POC)** developed for Block II of Telefónica's RFP. The main objective is to validate the technical and architectural feasibility of a distributed ecosystem for technical change management and deployment orchestration.

## 2. The Problem (Business Context)
Currently, the corporate change management workflow faces challenges of high technical complexity and the need for integration across multiple domains. The lack of a standardized and asynchronous workflow for creating **Technical Change Management (TCM)** and its subsequent post-deployment validation can generate operational bottlenecks and a lack of traceability.

## 3. POC Objectives
As per the guidelines in sections 2 and 21 of the specification, this solution focuses on:
* **Standardization:** Creating a single interface (API and UI) for change logging.
* **Decoupling:** Use Event-Driven Architecture (EDA) to separate change creation from deployment execution.
* **Reliability:** Ensure that each deployment is validated and its status is automatically fed back to the Change Management Group (CHG).
* **Observability:** Provide complete traceability of the change lifecycle through structured logs.

## 4. Solution Scope
The solution addresses two critical scenarios (Vertical Slices):
1. **Scenario 1:** Change registration, validation of mandatory data, and publication of the `ChangePreparedEvent` event.
2. **Scenario 2:** Consumption of the `DeployFinishedEvent` event, orchestration of post-execution validation, and change closure (`ChangeCompletedEvent`).

## 5. Added Value for Telefônica
* **Scalability:** Architecture ready to support the high volume of data from the CLIENT.
* **Security:** Implementation of Secure Coding and authentication from the design stage.
* **Agility:** Reducing coupling between development and infrastructure teams through well-defined event contracts.

## 6. Success Criteria
* Success in synchronous integration (API) with asynchronous publishing (Events).
* Clear demonstration of architectural trade-offs in technical decisions.
* Clean and testable code, focused on quality and not just volume of features.
[to go back](/.docs/README.md)

# ADR 0004: Asynchronous Processing Strategy with Quarkus Consumer

## Status
Accepted (Proposed)

## Context
The Project Cost Management (PCM) system must process data from heterogeneous sources:
* **Jira Integration:** Timesheet data for hours calculation.
* **Web Console:** Project registrations and manual parameters.
* **Future Integrations:** Payroll entries (Paycheck).

To meet the **Event-Driven Architecture** requirements (Item 6 of the RFP) and ensure that the user interface remains agile, it is necessary to separate write operations (Insert/Update) from read operations (Query via GraphQL), avoiding database bottlenecks and ensuring processing resilience.

## Decision
We will adopt **Quarkus** as the framework for the `pcm-quarkus-consumer` component, acting as a decoupled, message-oriented event processor.

### Technical Justifications:

1. **Serverless Architecture and Resource Efficiency (RFP Chapter 5):** The use of **Quarkus** with native compilation (**GraalVM**) allows deployment in an **AWS Lambda** model. This ensures a very low cold start and minimal memory consumption, optimizing operational costs (pay-per-use model) and allowing instant scalability to support peak event processing, as required for complex and distributed scenarios.

2. **Trigger Versatility and Event-Driven Design (RFP Chapter 6):** The component is designed to be agnostic to the event origin. Business logic can be triggered by multiple triggers: synchronous requests via **API Gateway**, asynchronous events in queues (**SQS/RabbitMQ**), or infrastructure events (S3). This fulfills the requirement of complete decoupling between producers and consumers.

3. **Background Processing Prioritization and Integrity:** By delegating writing to an asynchronous processor, we ensure that complex validations, cost calculations, and data integrity are executed with priority in the background. This allows for the application of strict **Secure Coding** rules and data sanitization without introducing latency in the user interface (UX), keeping the system responsive and secure even under high load (RFP Chapter 11).

4. **Centralized Security (API Gateway + Auth Server):** In compliance with **ADR-0001**, the write flow is protected by the **API Gateway** in conjunction with the **Authorization Server**. The Gateway performs primary JWT token validation and scope management, ensuring that `pcm-quarkus-consumer` processes only authenticated messages. This integration facilitates the injection of **Correlation IDs**, essential for the traceability required in Chapter 12 of the RFP.

5. **Product Scalability and Team Independence (RFP Chapter 16):** The decoupled architecture allows new services (e.g., payroll modules or new integration products) to be launched and expanded without impacting the current core. It is possible to scale the technical team proportionally to the expansion of services, allowing new squads to take on new micro-services in isolation, accelerating time-to-market and the continuous evolution of the solution.

## Consequences

### Positive
* **Resilience and Idempotence:** The separation of persistence layers facilitates the implementation of retry policies and fault handling (DLQ), ensuring that no technical change or deployment event is lost.
* **Superior User Experience (UX):** The interface remains fluid and performant, since heavy I/O operations and write logic are processed asynchronously.
* **Advanced Observability:** Centralization in the Gateway allows for the monitoring of relevant technical metrics and the precise diagnosis of failures throughout the event flow.
* **Infrastructure Optimization:** Cost reduction by using computational resources only during processing execution time, avoiding idle servers.
* **Facilitated Technological Evolution:** The architecture based on decoupled microservices allows for the granular updating of technologies and frameworks, mitigating the risks of obsolescence.

### Disadvantages / Risks
* **Eventual Consistency:** The data may take a few milliseconds to become available for reading after the request.

## References
* Item 6: Event-Driven Architecture
* Item 7: Backend Development (Quality and Decoupling)
* Item 12: Observability and Stability
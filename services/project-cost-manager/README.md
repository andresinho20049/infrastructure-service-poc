[to go back](/services/README.md)

# 📂 Product: Project Cost Manager (PCM)
The **Project Cost Manager (PCM)** is the financial engine of the `integration-service`. It is responsible for the precise calculation of project expenditures by correlating employee timesheets, payroll data (paychecks), and project timelines.

By centralizing business logic within **atomic database procedures**, the PCM guarantees data consistency and financial integrity across all consuming services.

## Services
 * **[Spring GraphQL](pcm-spring-graphql/README.md)**
 * **[Business Logic (Database)](pcm-database/README.md)** 

## 🏗 High-Level Architecture (Core Logic)
The PCM follows a **Layered Domain Logic** approach where the "Source of Truth" for business rules resides in the database layer:

- **Ingestion Layer (Quarkus):** High-speed message consumption.
- **Query Layer (Spring Boot):** Flexible GraphQL data exposure.
- **Logic Layer (PostgreSQL PL/pgSQL):** Centralized procedures for CRUD and cost calculations.

## 💼 Business Logic & Rules (Stored Procedures)
To ensure consistency across multiple squads, the following business operations are encapsulated as atomic functions:
### 1. Workforce Management (`insert_or_update_employee`)
- **Purpose:** Manages the lifecycle of project contributors.
- **Logic:** Handles synchronization of employee metadata, position mapping, and hiring/termination dates to ensure costs are only allocated during active employment. 

### 2. Time & Effort Tracking (`insert_or_update_timesheet`)
- **Purpose:** Captures the "Quantity" of work.
- **Logic:** Validates the period of work against specific project IDs and employee IDs, creating the link between effort and cost.

### 3. Financial Ingestion (`insert_or_update_paycheck`)
- **Purpose:** Captures the "Cost" of work. 
- **Logic:** Automatically calculates `net_pay` by processing `gross_earn` and `deductions`. This data serves as the basis for calculating the hourly/project rate.

### 4. Project Governance (`insert_or_update_project`)
- **Purpose:** Defines the budget buckets.
- **Logic:** Manages project windows (Start/End dates) and ensures all associated costs and timesheets fall within the valid project lifecycle.
    

## 🛠 Technical Benefits of Procedural Logic
|**Feature**|**Technical Benefit**|**Business Impact**|
|---|---|---|
|**Atomic Upserts**|Prevents race conditions during high-volume ingestion.|**Zero Data Corruption** in financial reports.|
|**Encapsulated Rules**|Logic is shared between Spring and Quarkus services.|**Consistency:** One rule, multiple access points.|
|**Reduced Latency**|Minimizes round-trips between the app and the DB.|**Performance:** Faster real-time dashboard updates.|
|**Audit Ready**|Automatic `updated_at` and `updated_username` handling.|**Compliance:** Full traceability for Telefonica audits.|


## 📊 Cost Calculation Logic (The "How")

The system calculates project costs by executing a cross-reference between:
1. **Hours Logged:** Totalized via `timesheet`. 
2. **Rate per Hour:** Derived from `paycheck` (Net Pay) / (Total Monthly Hours).   
3. **Allocation:** `Project Cost = (Employee Hourly Rate * Project Hours)`.

## 🛡 Security & Access
Access to these procedures is restricted to the **PCM Resource Server**.
- **Authentication:** Managed via the `authorization-server`.
- **Execution:** Consumers/APIs must provide a valid `p_updated_username` (extracted from the JWT) to ensure all changes are attributed to a specific actor or system.
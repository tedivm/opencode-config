# Architecture: [Project Name]

> [One-sentence description of what the system is and what it does.]

## Table of Contents

- [System Class](#system-class)
- [Architecture Overview](#architecture-overview)
- [Interfaces](#interfaces)
- [Layers](#layers)
- [Components](#components)
- [Data](#data)
- [Deployment](#deployment)
- [Scale](#scale)
- [Assumptions](#assumptions)
- [Open Questions](#open-questions)

## System Class

| Field                   | Value                                                |
| ----------------------- | ---------------------------------------------------- |
| **Audience**            | [internal team / customers / open source / mixed]    |
| **Scale**               | [expected users, requests, data volume]              |
| **Failure impact**      | [annoyance / lost productivity / financial / safety] |
| **Hosting cost budget** | [monthly cost target / unconstrained]                |

## Architecture Overview

```mermaid
graph LR
  subgraph Interfaces
    CLI[CLI]
    API[REST API]
    Web[Web Frontend]
    MCP[MCP Server]
  end

  subgraph Application
    SVC[Service Layer]
    AUTH[Auth Service]
  end

  subgraph Data
    DB[(Primary DB)]
    CACHE[(Cache)]
  end

  subgraph External
    EXT1[External Service 1]
    EXT2[External Service 2]
  end

  CLI --> SVC
  API --> SVC
  Web --> API
  MCP --> SVC
  SVC --> DB
  SVC --> CACHE
  SVC --> EXT1
  SVC --> EXT2
  AUTH --> DB
```

## Interfaces

### [Interface Name]

**Used by:** [persona names]
**Framework/technology:** [technology choice]
**Purpose:** [what this interface enables]

[Description of the interface, its capabilities, and how it connects to the service layer.]

### [Interface Name]

[Repeat for each interface.]

## Layers

### Interface Layer

[How each interface is structured. Framework choices. Conventions for routing, error handling, input validation.]

### Service Layer

[The business logic layer. How it is organized. How interfaces access it. What rules it enforces.]

### Data Access Layer

[How data is accessed. ORM or raw queries. Transaction management. Connection pooling.]

### Infrastructure Layer

[Configuration management. Logging. Monitoring. Caching strategy.]

## Components

### [Component Name]

**Layer:** [which layer it lives in]
**Responsibility:** [single-sentence description of what it owns]
**Exposes:** [what it exposes to other components or interfaces]
**Depends on:** [what it depends on]

[Description of the component's boundaries and internal structure at a high level.]

### [Component Name]

[Repeat for each component.]

## Data

### Primary Store

**Type:** [database type and version]
**Rationale:** [why this store for this workload]
**What it stores:** [key entities and their relationships at a high level]

### Secondary Stores

[Cache, search index, object storage, message queues — what, why, and what they store.]

### Data Flow

[How data moves through the system. Ingestion → processing → storage → consumption. Where transformations happen.]

### Consistency Model

[Where strong consistency is required. Where eventual consistency is acceptable. Why.]

## Deployment

### Packaging

[Containerized, bare metal, serverless, hybrid. What gets packaged and how.]

### Environments

[How dev, staging, production differ. Configuration strategy.]

### CI/CD

[Build, test, deploy pipeline. What is automated, what is manual.]

### Observability

[Logging strategy. Metrics. Tracing. Alerting. What gets monitored and why.]

## Scale

### Expected Load

[Users, requests per second, data volume. Growth projections.]

### Scaling Strategy

[Horizontal, vertical, neither. What scales and how.]

### Known Bottlenecks

[What breaks first under load. How to address it.]

### Escape Hatches

[Which boundaries are kept clean for future scaling. What is deferred and why.]

## Assumptions

[List all assumptions marked during drafting. Each should be resolvable through developer conversation or research.]

- [ASSUMPTION — verify] [Assumption text]
- [ASSUMPTION — verify] [Assumption text]

## Open Questions

[Unresolved questions that block finalizing the architecture.]

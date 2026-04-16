# Azure Data Engineering Template

A practical, production‑minded template for building **Azure‑native data engineering platforms**.  
It provides ready‑made, opinionated patterns for **ADLS ingestion**, **Azure Data Factory orchestration**, **Synapse Spark transformations**, **Azure Functions validation**, and **BI‑ready Gold layers**.

Use this repository as a **GitHub Template** to accelerate project setup with a consistent, enterprise‑grade starting point for Azure data platforms.

---

## What’s Included

### End‑to‑end data flow

```
API / File Source
        ↓
Azure Data Factory (Orchestration)
        ↓
ADLS Gen2 (Raw)
        ↓
Synapse Spark (Bronze)
        ↓
Synapse Spark (Silver)
        ↓
Azure Function (Data Validation)
        ↓
Synapse SQL / Power BI (Gold)
```

### Platform components

- Terraform infrastructure scaffolding (Resource Group, ADLS, ADF, Synapse)
- Parameterised Azure Data Factory ingestion pipelines
- ADLS Gen2 medallion zones (raw / bronze / silver / curated)
- Synapse Spark notebooks for Bronze and Silver layers
- Azure Function for post‑ingestion / post‑Silver validation
- Gold‑layer SQL views for analytics and BI
- End‑to‑end orchestration pipeline
- CI validation and deploy hooks
- Makefile‑driven developer experience

---

## Repository Structure

```
infra/                  # Terraform (RG, ADLS, ADF, Synapse)
adf/                    # Data Factory pipelines, datasets, linked services
synapse/                # Spark notebooks and SQL (Bronze / Silver / Gold)
functions/              # Azure Function validation logic
config/                 # Environment configuration (dev / prod)
docs/                   # Architecture and platform documentation
.github/workflows/      # CI/CD pipelines
Makefile                # Developer & CI entry points
env.example             # Environment variable template
README.md               # This file
```

---

## Quick Start

### 1. Create a repository from this template
Click **“Use this template”** in GitHub and create a new repository.

### 2. Configure your environment

```bash
cp env.example .env
# Populate required values
```

### 3. Deploy infrastructure

```bash
make infra-init
make infra-apply
```

### 4. Publish pipelines and functions

```bash
make deploy-functions
make publish-adf
```

### 5. Run the platform

Trigger the **Full_Ingestion_Pipeline** in Azure Data Factory.

---

## Data Layer Responsibilities

### Raw
- Immutable landing zone
- Source‑native formats
- Partitioned by source and ingest date
- No schema enforcement

### Bronze
- Minimal transformation
- Ingestion metadata added
- Append‑only
- Audit‑friendly

### Silver
- Cleaned and conformed
- Deduplicated
- Typed schemas
- Analytics‑ready

### Gold
- Business‑focused views
- BI and reporting layer
- No raw transformations

---

## Design Principles

- Infrastructure as Code first
- Managed Identity over secrets
- Clear separation of concerns
- Medallion architecture enforced
- Idempotent, replayable pipelines
- Template over framework
- Opinionated, but extensible

---

## When to Use This Template

This template is well suited for:

- Greenfield Azure data platforms
- Enterprise ingestion and analytics pipelines
- Teams standardising delivery across projects
- Migrations from AWS Glue / Redshift architectures
- Synapse‑centric data platforms
- Databricks‑adjacent but Azure‑native stacks

---

## Extending the Template

Common extensions include:

- Event Hub or Service Bus streaming ingestion
- Serverless SQL external tables
- Power BI semantic models
- dbt‑based Silver/Gold transformations
- Advanced data quality frameworks
- Databricks‑on‑Azure variant

---

## Developer Experience

```bash
make help
make validate
make infra-plan
make infra-apply
make deploy-functions
make publish-adf
```

---

## CI/CD Overview

- CI: Terraform validation and linting on pull requests
- Deploy: Manual workflow for infrastructure, functions, and ADF publish

---

## License & Contributions

Internal template. Contributions welcome via pull request.

---

Status: Stable – suitable as a v1.0 Azure data platform template.

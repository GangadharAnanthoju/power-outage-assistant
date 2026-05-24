# Codex.md

# Complete Development Lifecycle and CI/CD Guide

## Project

Power Outage Information & Ticketing Assistant using Microsoft Copilot Studio, Power Automate, Dataverse/SharePoint, Azure Functions, API Management, Power BI, and Terraform.

## Purpose of This File

This file is intended for a coding agent or development team to build the full project lifecycle from repository setup through coding, infrastructure provisioning, CI/CD, testing, release, and production support.

The implementation must support a 4-month delivery timeline and demonstrate enterprise-grade development practices.

## Guiding Principles

- Use Copilot Studio for conversational user experience.
- Use Power Automate for workflow orchestration.
- Use Dataverse or SharePoint for inquiry and ticket tracking.
- Use Azure Functions for custom validation, transformation, mock API, and backend abstraction.
- Use API Management for secure API façade.
- Use Terraform for Azure infrastructure provisioning.
- Use Power Platform solution packaging for Copilot Studio, flows, Dataverse artifacts, and environment movement.
- Use Azure DevOps pipelines for CI/CD.
- Apply environment-specific configuration for Dev, Test, UAT, and Prod.
- Avoid hard-coded secrets.
- Apply monitoring, audit logging, and operational dashboards.

## End-to-End Lifecycle

```text
Plan
  -> Design
    -> Build
      -> Unit Test
        -> Package
          -> Terraform Plan
            -> Terraform Apply
              -> Deploy Azure Functions
                -> Deploy Power Platform Solution
                  -> Integration Test
                    -> UAT
                      -> Release Approval
                        -> Production Deployment
                          -> Monitor and Support
```

## Target Architecture

```text
Customers / Call Center Agents
        |
        v
Copilot Studio Bot
        |
        v
Power Automate Cloud Flows
        |
        |-- Dataverse / SharePoint
        |-- Email / SMS / Teams Notifications
        |-- Azure Functions
        |
        v
API Management
        |
        v
Backend Systems
        |-- Outage Management System
        |-- Customer Information System
        |-- Ticketing System / ServiceNow
        |-- GIS / Outage Map API
        |
        v
Application Insights + Power BI Dashboard
```

## Implementation Phases

## Phase 1: Repository and Environment Setup

### Tasks

1. Create Azure DevOps project.
2. Create Git repository.
3. Create branch policy.
4. Create Dev, Test, UAT, and Prod variable groups.
5. Create Azure service connection.
6. Configure workload identity federation if supported.
7. Configure Terraform remote state storage.
8. Install and configure Power Platform CLI.
9. Create Power Platform environments.
10. Create base solution in Power Platform.

### Repository Structure

```text
power-outage-assistant/
├── README.md
├── claud.md
├── Codex.md
├── docs/
│   ├── architecture.md
│   ├── data-model.md
│   ├── api-contracts.md
│   ├── conversation-design.md
│   ├── deployment-guide.md
│   ├── test-plan.md
│   └── support-runbook.md
├── src/
│   └── functions/
│       ├── OutageAssistant.Functions/
│       │   ├── api/
│       │   │   ├── outage_status.py
│       │   │   ├── create_ticket.py
│       │   │   ├── ticket_status.py
│       │   │   └── customer_validate.py
│       │   ├── shared/
│       │   │   ├── config.py
│       │   │   ├── logging.py
│       │   │   ├── validation.py
│       │   │   └── models.py
│       │   ├── tests/
│       │   ├── requirements.txt
│       │   └── host.json
├── infra/
│   └── terraform/
│       ├── backend/
│       ├── modules/
│       │   ├── resource-group/
│       │   ├── storage-account/
│       │   ├── app-service-plan/
│       │   ├── function-app/
│       │   ├── key-vault/
│       │   ├── application-insights/
│       │   ├── log-analytics/
│       │   ├── api-management/
│       │   └── power-platform/
│       └── envs/
│           ├── dev/
│           ├── test/
│           ├── uat/
│           └── prod/
├── power-platform/
│   ├── solution/
│   ├── unpacked/
│   ├── settings/
│   │   ├── dev.settings.json
│   │   ├── test.settings.json
│   │   ├── uat.settings.json
│   │   └── prod.settings.json
│   └── deployment/
├── pipelines/
│   ├── azure-pipelines-infra.yml
│   ├── azure-pipelines-functions.yml
│   ├── azure-pipelines-powerplatform.yml
│   ├── azure-pipelines-release.yml
│   └── templates/
└── tests/
    ├── postman/
    ├── uat/
    └── load/
```

## Phase 2: Terraform Infrastructure Development

## Azure Resources to Provision

Terraform must provision the following Azure resources:

- Resource group
- Storage account for Function App
- Storage account/container for Terraform remote state
- App Service Plan
- Azure Function App
- Application Insights
- Log Analytics Workspace
- Azure Key Vault
- API Management
- Managed identity assignments
- Role assignments
- Optional Service Bus namespace and queue/topic
- Optional Azure Communication Services or SMS integration placeholder

## Power Platform Resources with Terraform

Use Terraform where suitable for Power Platform environment-level resources, such as:

- Power Platform environment
- Dataverse environment settings where supported
- DLP policies where supported
- Environment-level governance artifacts

Important: Power Platform Terraform is useful for environment and governance infrastructure. Application artifacts such as Copilot Studio agent topics, Power Automate flows, Dataverse tables, and connection references should normally be handled through Power Platform Solutions and ALM deployment, not only Terraform.

## Terraform Backend Configuration

Create remote state storage:

```hcl
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-outage"
    storage_account_name = "sttfoutage001"
    container_name       = "tfstate"
    key                  = "outage-assistant-dev.tfstate"
  }
}
```

## Terraform Providers

```hcl
terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 2.50"
    }
    powerplatform = {
      source  = "microsoft/power-platform"
      version = ">= 2.0.0"
    }
  }
}

provider "azurerm" {
  features {}
}
```

## Example Environment Variables

```hcl
variable "environment" {
  type        = string
  description = "Environment name: dev, test, uat, prod"
}

variable "location" {
  type        = string
  description = "Azure region"
  default     = "eastus"
}

variable "project_name" {
  type        = string
  description = "Project short name"
  default     = "outage"
}
```

## Example Azure Function App Terraform Module Usage

```hcl
module "function_app" {
  source              = "../../modules/function-app"
  project_name        = var.project_name
  environment         = var.environment
  location            = var.location
  resource_group_name = module.resource_group.name
  storage_account_id  = module.storage_account.id
  app_service_plan_id = module.app_service_plan.id
  app_insights_key    = module.application_insights.instrumentation_key
  key_vault_uri       = module.key_vault.vault_uri
}
```

## Phase 3: Azure Functions Development

## Runtime Recommendation

Use Python Azure Functions or .NET isolated worker. For this project, Python is acceptable and aligns well with fast API-wrapper development.

## Function Endpoints

### 1. Customer Validation

```text
GET /api/customer/validate
```

Validates service address, account number, and phone number.

### 2. Outage Status

```text
GET /api/outage/status
```

Returns outage status by ZIP code, account number, or address.

### 3. Create Outage Ticket

```text
POST /api/outage/ticket
```

Creates outage ticket or returns existing outage ticket if duplicate found.

### 4. Ticket Status

```text
GET /api/ticket/status
```

Returns ticket status, crew status, and restoration ETA.

## Sample Function Logic

```python
import azure.functions as func
import json
import logging
from datetime import datetime, timedelta

app = func.FunctionApp()

@app.route(route="outage/status", methods=["GET"])
def outage_status(req: func.HttpRequest) -> func.HttpResponse:
    zip_code = req.params.get("zipCode")
    service_address = req.params.get("serviceAddress")
    account_number = req.params.get("accountNumber")

    if not zip_code and not service_address and not account_number:
        return func.HttpResponse(
            json.dumps({"error": "zipCode, serviceAddress, or accountNumber is required"}),
            status_code=400,
            mimetype="application/json"
        )

    response = {
        "outageFound": True,
        "area": "Atlanta, GA",
        "status": "Crew Assigned",
        "restorationETA": (datetime.utcnow() + timedelta(hours=3)).isoformat() + "Z",
        "cause": "Storm related equipment damage",
        "ticketNumber": "OUT-293847"
    }

    logging.info("Outage status request processed")
    return func.HttpResponse(json.dumps(response), status_code=200, mimetype="application/json")
```

## Logging Requirements

Each API must log:

- Correlation ID
- Request type
- Source channel
- Response status
- Backend latency
- Error details

## Phase 4: API Management Configuration

## APIs to Expose

- /outage/status
- /outage/ticket
- /ticket/status
- /customer/validate

## APIM Policies

Apply the following policies:

- Validate subscription key or OAuth token.
- Rate limit by caller.
- Set correlation ID.
- Rewrite backend URL to Function App.
- Return standard error payload.
- Mask sensitive response fields.

## Example APIM Policy

```xml
<policies>
  <inbound>
    <base />
    <set-header name="x-correlation-id" exists-action="override">
      <value>@(Guid.NewGuid().ToString())</value>
    </set-header>
    <rate-limit calls="100" renewal-period="60" />
    <set-backend-service base-url="https://func-outage-dev.azurewebsites.net/api" />
  </inbound>
  <backend>
    <base />
  </backend>
  <outbound>
    <base />
  </outbound>
  <on-error>
    <base />
    <return-response>
      <set-status code="500" reason="Integration Error" />
      <set-body>{"error":"Unable to process outage request at this time."}</set-body>
    </return-response>
  </on-error>
</policies>
```

## Phase 5: Power Platform Solution Development

## Solution Name

```text
OutageAssistant
```

## Components

- Copilot Studio agent
- Power Automate flows
- Dataverse tables
- Connection references
- Environment variables
- Security roles
- Cloud flow child flows

## Environment Variables

| Name | Description | Example |
|---|---|---|
| OutageApiBaseUrl | APIM base URL | https://apim-outage-dev.azure-api.net |
| TicketApiBaseUrl | Ticketing API base URL | https://apim-outage-dev.azure-api.net |
| OperationsTeamsChannel | Teams channel/webhook | Operations Alerts |
| NotificationSender | Sender email | outage-support@example.com |
| EnvironmentName | Environment name | dev |

## Dataverse Tables

- OutageTicket
- CustomerInquiry
- NotificationLog
- EscalationQueue
- BotAuditLog

## Copilot Studio Topics

- Check Outage Status
- Report Outage
- Ticket Status
- Restoration ETA
- Planned Maintenance
- Safety Emergency
- Escalate to Agent
- Fallback
- End Conversation

## Flow Packaging

All flows must be added to the Power Platform solution. Do not manually recreate flows in higher environments.

## Phase 6: Power Automate Flow Implementation

## Flow: PA_CheckOutageStatus

### Trigger

Copilot Studio action trigger.

### Steps

1. Receive input from Copilot Studio.
2. Validate required fields.
3. Call APIM endpoint /outage/status.
4. Parse JSON response.
5. Create CustomerInquiry record.
6. Return response to Copilot Studio.

### Error Handling

- Scope: Try
- Scope: Catch
- Scope: Finally
- Log failure to Dataverse.
- Return friendly error response.

## Flow: PA_CreateOutageTicket

### Steps

1. Receive customer and outage details.
2. Validate address and phone.
3. Check duplicate outage.
4. Call APIM endpoint /outage/ticket.
5. Create OutageTicket record.
6. Send confirmation email.
7. Return ticket details.

## Flow: PA_SafetyEscalation

### Steps

1. Receive emergency details.
2. Create emergency ticket.
3. Create EscalationQueue record.
4. Send Teams alert.
5. Send customer confirmation.
6. Return safety response.

## Flow: PA_GetTicketStatus

### Steps

1. Receive ticket number.
2. Call /ticket/status.
3. Parse ticket status.
4. Log inquiry.
5. Return status response.

## Phase 7: CI/CD with Azure DevOps and Terraform

## Pipeline 1: Infrastructure Pipeline

File:

```text
pipelines/azure-pipelines-infra.yml
```

### Stages

1. Validate
2. Plan
3. Security Scan
4. Manual Approval
5. Apply
6. Output Publish

### Sample Pipeline

```yaml
trigger:
  branches:
    include:
      - main
      - develop
  paths:
    include:
      - infra/terraform/**

parameters:
  - name: environment
    displayName: Environment
    type: string
    default: dev
    values:
      - dev
      - test
      - uat
      - prod

variables:
  terraformVersion: '1.8.0'
  workingDirectory: 'infra/terraform/envs/${{ parameters.environment }}'

stages:
- stage: Validate
  displayName: Terraform Validate
  jobs:
  - job: validate
    steps:
    - checkout: self
    - task: TerraformInstaller@1
      inputs:
        terraformVersion: $(terraformVersion)
    - script: terraform fmt -check -recursive
      workingDirectory: $(workingDirectory)
      displayName: Terraform Format Check
    - script: terraform init
      workingDirectory: $(workingDirectory)
      displayName: Terraform Init
    - script: terraform validate
      workingDirectory: $(workingDirectory)
      displayName: Terraform Validate

- stage: Plan
  displayName: Terraform Plan
  dependsOn: Validate
  jobs:
  - job: plan
    steps:
    - checkout: self
    - task: TerraformInstaller@1
      inputs:
        terraformVersion: $(terraformVersion)
    - script: terraform init
      workingDirectory: $(workingDirectory)
      displayName: Terraform Init
    - script: terraform plan -out=tfplan
      workingDirectory: $(workingDirectory)
      displayName: Terraform Plan
    - publish: $(workingDirectory)/tfplan
      artifact: terraform-plan

- stage: Apply
  displayName: Terraform Apply
  dependsOn: Plan
  condition: and(succeeded(), ne('${{ parameters.environment }}', 'prod'))
  jobs:
  - deployment: apply
    environment: ${{ parameters.environment }}
    strategy:
      runOnce:
        deploy:
          steps:
          - checkout: self
          - task: TerraformInstaller@1
            inputs:
              terraformVersion: $(terraformVersion)
          - script: terraform init
            workingDirectory: $(workingDirectory)
            displayName: Terraform Init
          - script: terraform apply -auto-approve tfplan
            workingDirectory: $(workingDirectory)
            displayName: Terraform Apply
```

## Pipeline 2: Azure Functions Build and Deploy

File:

```text
pipelines/azure-pipelines-functions.yml
```

### Stages

1. Build
2. Unit Test
3. Package
4. Deploy Dev
5. Deploy Test
6. Deploy UAT
7. Deploy Prod

### Sample Pipeline

```yaml
trigger:
  branches:
    include:
      - main
      - develop
  paths:
    include:
      - src/functions/**

variables:
  pythonVersion: '3.11'
  functionProject: 'src/functions/OutageAssistant.Functions'

stages:
- stage: Build
  jobs:
  - job: build
    steps:
    - checkout: self
    - task: UsePythonVersion@0
      inputs:
        versionSpec: $(pythonVersion)
    - script: |
        python -m pip install --upgrade pip
        pip install -r requirements.txt
        pip install pytest
        pytest tests --junitxml=test-results.xml
      workingDirectory: $(functionProject)
      displayName: Install and Test
    - task: ArchiveFiles@2
      inputs:
        rootFolderOrFile: $(functionProject)
        includeRootFolder: false
        archiveType: zip
        archiveFile: $(Build.ArtifactStagingDirectory)/functionapp.zip
        replaceExistingArchive: true
    - publish: $(Build.ArtifactStagingDirectory)/functionapp.zip
      artifact: functionapp

- stage: Deploy_Dev
  dependsOn: Build
  jobs:
  - deployment: deploy_dev
    environment: dev
    strategy:
      runOnce:
        deploy:
          steps:
          - download: current
            artifact: functionapp
          - task: AzureFunctionApp@2
            inputs:
              azureSubscription: 'sc-outage-dev'
              appType: functionAppLinux
              appName: 'func-outage-dev-eastus'
              package: '$(Pipeline.Workspace)/functionapp/functionapp.zip'
```

## Pipeline 3: Power Platform Solution Pipeline

File:

```text
pipelines/azure-pipelines-powerplatform.yml
```

### Stages

1. Export unmanaged solution from Dev.
2. Unpack solution into source control format.
3. Run Solution Checker.
4. Pack managed solution.
5. Import managed solution to Test.
6. Import managed solution to UAT.
7. Import managed solution to Prod with approval.

### Sample Pipeline

```yaml
trigger:
  branches:
    include:
      - main
  paths:
    include:
      - power-platform/**

variables:
  solutionName: 'OutageAssistant'
  solutionFolder: 'power-platform/unpacked'
  buildArtifact: 'powerplatform-solution'

stages:
- stage: Validate_Solution
  jobs:
  - job: validate
    steps:
    - checkout: self
    - task: PowerPlatformToolInstaller@2
      displayName: Install Power Platform Tools
    - task: PowerPlatformPackSolution@2
      inputs:
        SolutionSourceFolder: '$(solutionFolder)'
        SolutionOutputFile: '$(Build.ArtifactStagingDirectory)/$(solutionName)_managed.zip'
        SolutionType: Managed
    - task: PowerPlatformChecker@2
      inputs:
        PowerPlatformSPN: 'pp-spn-dev'
        RuleSet: '0ad12346-e108-40b8-a956-9a8f95ea18c9'
        FilesToAnalyze: '$(Build.ArtifactStagingDirectory)/$(solutionName)_managed.zip'
    - publish: '$(Build.ArtifactStagingDirectory)/$(solutionName)_managed.zip'
      artifact: $(buildArtifact)

- stage: Deploy_Test
  dependsOn: Validate_Solution
  jobs:
  - deployment: deploy_test
    environment: test
    strategy:
      runOnce:
        deploy:
          steps:
          - download: current
            artifact: $(buildArtifact)
          - task: PowerPlatformToolInstaller@2
          - task: PowerPlatformImportSolution@2
            inputs:
              authenticationType: PowerPlatformSPN
              PowerPlatformSPN: 'pp-spn-test'
              SolutionInputFile: '$(Pipeline.Workspace)/$(buildArtifact)/$(solutionName)_managed.zip'
              AsyncOperation: true
              MaxAsyncWaitTime: '60'
```

## Pipeline 4: End-to-End Release Pipeline

File:

```text
pipelines/azure-pipelines-release.yml
```

### Purpose

Coordinate complete release across infrastructure, application code, and Power Platform artifacts.

### Stages

1. Pre-checks
2. Terraform Plan
3. Terraform Apply
4. Function App Deploy
5. API Management Policy Deploy
6. Power Platform Solution Import
7. Smoke Test
8. UAT Approval
9. Production Release
10. Post-deployment Validation

## Phase 8: Configuration Management

## Environment Variables

Use Power Platform environment variables for:

- API base URL
- APIM subscription key reference
- Notification sender
- Teams channel reference
- Environment name
- Logging level

Use Azure App Settings for:

- ENVIRONMENT_NAME
- KEY_VAULT_URI
- APPINSIGHTS_CONNECTION_STRING
- APIM_BASE_URL
- BACKEND_TIMEOUT_SECONDS

Use Key Vault for:

- APIM subscription keys
- Backend API credentials
- SMS gateway token
- ServiceNow integration token

## Phase 9: Testing Lifecycle

## Unit Tests

Run on every pull request:

- Python function unit tests
- Terraform validate
- Terraform fmt
- Static code scan
- Power Platform Solution Checker

## Integration Tests

Run after Dev deployment:

- Outage lookup API test
- Ticket creation API test
- Ticket status API test
- Power Automate test run
- Dataverse record validation
- Notification send validation

## UAT Tests

Execute manually or with guided scripts:

- Customer checks outage status.
- Customer creates outage ticket.
- Customer checks ticket status.
- Emergency downed wire scenario.
- Call-center agent creates ticket.
- Planned maintenance inquiry.
- API failure fallback message.

## Smoke Test Checklist

- Copilot Studio bot opens successfully.
- Main topics trigger correctly.
- Power Automate flows are turned on.
- Connection references are valid.
- Azure Function health endpoint returns success.
- APIM endpoint returns success.
- Dataverse records are created.
- Teams alert is sent.
- Application Insights receives logs.

## Phase 10: Deployment Strategy

## Environments

| Environment | Purpose |
|---|---|
| Dev | Build and developer testing |
| Test | Integration testing |
| UAT | Business validation |
| Prod | Production use |

## Promotion Flow

```text
Dev unmanaged solution
  -> Export
  -> Unpack to source control
  -> Pack managed solution
  -> Import to Test
  -> Import to UAT
  -> Approval
  -> Import to Prod
```

## Infrastructure Promotion

```text
Terraform Dev
  -> Terraform Test
  -> Terraform UAT
  -> Terraform Prod with manual approval
```

## Rollback Strategy

## Azure Function Rollback

- Redeploy previous artifact.
- Use deployment slots if available.
- Validate health endpoint.

## Terraform Rollback

- Review state.
- Revert commit.
- Run terraform plan.
- Apply only approved rollback changes.
- Avoid manual resource deletion outside Terraform.

## Power Platform Rollback

- Import previous managed solution version.
- Disable new flows if required.
- Restore environment backup if necessary.
- Validate connection references.

## Phase 11: Monitoring and Operations

## Monitoring Components

- Application Insights for Azure Functions.
- Power Automate run history.
- Dataverse audit tables.
- API Management analytics.
- Power BI dashboard.
- Azure Monitor alerts.

## Alerts

Create alerts for:

- Function App failure rate greater than threshold.
- API response time greater than threshold.
- Power Automate safety escalation flow failure.
- Ticket creation failure.
- APIM 5xx errors.
- Notification failure rate.

## Power BI Dashboard Pages

### Page 1: Executive Summary

- Total outage inquiries
- Tickets created
- Bot containment rate
- Average restoration ETA availability
- Emergency escalations

### Page 2: Operations

- Ticket status by region
- SLA status
- Failed ticket creations
- High-priority incidents
- Notification success rate

### Page 3: Bot Analytics

- Topic usage
- Fallback count
- Escalate-to-agent count
- Average conversation duration
- Abandoned conversations

### Page 4: API and Flow Health

- API latency
- API error rate
- Flow success/failure count
- Retry count
- Dependency failures

## Phase 12: Security and Governance

## Security Controls

- Microsoft Entra ID for internal users.
- Least privilege security roles.
- Key Vault for secrets.
- No credentials in source control.
- Managed identities where supported.
- API Management subscription and OAuth policy.
- Power Platform DLP policies.
- Separate Dev/Test/UAT/Prod environments.

## Data Protection

- Mask account numbers where possible.
- Avoid storing full sensitive payloads in logs.
- Retain audit logs based on policy.
- Secure Dataverse tables with role-based access.
- Use secure inputs/outputs in Power Automate for sensitive steps.

## Code Review Checklist

- No hard-coded secrets.
- Valid error handling.
- Retry policy applied.
- Logging implemented.
- Correlation ID included.
- Terraform formatted.
- Unit tests passed.
- Solution Checker passed.
- Documentation updated.

## Pull Request Requirements

Every PR must include:

- Clear summary of change.
- Associated work item.
- Test evidence.
- Screenshots for Copilot/flow changes where applicable.
- Terraform plan output for infra changes.
- Reviewer approval.

## Work Item Breakdown

## Epic 1: Conversation Experience

- Build Check Outage Status topic.
- Build Report Outage topic.
- Build Ticket Status topic.
- Build Safety Emergency topic.
- Build Planned Maintenance topic.
- Build fallback topic.

## Epic 2: Workflow Automation

- Build PA_CheckOutageStatus.
- Build PA_CreateOutageTicket.
- Build PA_GetTicketStatus.
- Build PA_SafetyEscalation.
- Build PA_SendNotification.
- Build PA_AuditLog.

## Epic 3: Azure Integration Layer

- Build customer validation function.
- Build outage status function.
- Build ticket creation function.
- Build ticket status function.
- Configure API Management.
- Configure Application Insights.

## Epic 4: Data and Reporting

- Create Dataverse tables.
- Create audit logging.
- Create Power BI dataset.
- Build Power BI dashboard.
- Create operational metrics.

## Epic 5: DevOps and CI/CD

- Create Terraform modules.
- Create infrastructure pipeline.
- Create function deployment pipeline.
- Create Power Platform solution pipeline.
- Create release pipeline.
- Configure approvals and environments.

## Epic 6: Testing and Release

- Create test plan.
- Execute system testing.
- Execute UAT.
- Fix defects.
- Prepare release notes.
- Execute production deployment.

## Sample User Stories

## User Story 1

As a customer, I want to check outage status by ZIP code so that I can know whether my area is impacted.

### Acceptance Criteria

- Bot asks for ZIP code.
- Bot calls outage lookup flow.
- Bot returns outage status and restoration ETA if available.
- Inquiry is logged.

## User Story 2

As a customer, I want to report a power outage so that the utility company can create a ticket and notify me of updates.

### Acceptance Criteria

- Bot collects required customer information.
- Bot checks duplicate outage.
- Bot creates ticket.
- Bot sends confirmation.
- Ticket is stored in Dataverse.

## User Story 3

As an operations team member, I want emergency outage reports to trigger Teams alerts so that safety incidents are handled quickly.

### Acceptance Criteria

- Emergency keywords trigger safety topic.
- Bot gives immediate safety response.
- Flow creates high-priority ticket.
- Teams alert is sent.
- Escalation record is created.

## Definition of Ready

A story is ready when:

- Business requirement is clear.
- Inputs and outputs are defined.
- API dependency is identified.
- Test criteria are documented.
- Environment configuration is known.

## Definition of Done

A story is done when:

- Bot or flow is built.
- Unit testing is complete.
- Integration testing is complete.
- Error handling is added.
- Audit logging is added.
- Documentation is updated.
- Pull request is approved.
- Deployment artifact is generated.

## Production Release Checklist

- Infrastructure deployed by Terraform.
- Azure Functions deployed and tested.
- API Management policies validated.
- Power Platform managed solution imported.
- Connection references configured.
- Environment variables updated.
- Cloud flows turned on.
- Copilot Studio bot published.
- Teams alerts tested.
- Email notifications tested.
- Power BI dashboard refreshed.
- Application Insights alerts enabled.
- Support runbook shared.
- Rollback plan approved.

## Support Runbook Summary

## Common Issue: Flow Failure

1. Check Power Automate run history.
2. Identify failed action.
3. Check APIM response code.
4. Check Function App logs in Application Insights.
5. Retry failed flow if safe.
6. Create incident if repeated failure.

## Common Issue: Bot Not Returning Outage Status

1. Confirm topic trigger phrase.
2. Check flow connection reference.
3. Check APIM endpoint health.
4. Check Function App health.
5. Validate environment variable values.

## Common Issue: Ticket Not Created

1. Check PA_CreateOutageTicket run history.
2. Validate required input fields.
3. Check duplicate ticket logic.
4. Check ticket API response.
5. Review Dataverse OutageTicket table.

## Common Issue: Teams Alert Not Sent

1. Check PA_SafetyEscalation flow.
2. Validate Teams connector connection.
3. Confirm operations channel exists.
4. Check permissions.
5. Retry notification step.

## Final Deliverables

- Copilot Studio outage assistant.
- Power Automate cloud flows.
- Dataverse/SharePoint data model.
- Azure Function API wrapper.
- API Management façade.
- Terraform infrastructure modules.
- Azure DevOps CI/CD pipelines.
- Power BI dashboard.
- Test plan and test evidence.
- Deployment guide.
- Support runbook.
- Resume-ready project documentation.

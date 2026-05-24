# claud.md

# Power Outage Information & Ticketing Assistant

## Project Summary

Build a 4-month enterprise Power Platform solution for an energy utility scenario using Microsoft Copilot Studio and Power Automate. The assistant helps customers and call-center agents check outage status, report power interruptions, create outage tickets, receive restoration updates, and escalate emergency safety scenarios.

This project is designed for a Southern Company-style energy and utilities environment and is intended to demonstrate practical experience with Copilot Studio, Power Automate, Dataverse/SharePoint, Azure Functions, API Management, monitoring, and Terraform-based Azure infrastructure provisioning.

## Business Objective

Reduce call-center load during outage events by providing a conversational assistant that can:

- Answer outage status questions.
- Create outage tickets.
- Check existing ticket status.
- Provide restoration ETA when available.
- Handle planned maintenance inquiries.
- Escalate emergency scenarios such as downed wires, sparks, burning smell, or transformer issues.
- Notify customers and operations teams using email, SMS, and Microsoft Teams.
- Track inquiry and ticket history for operational reporting.

## Target Users

### Customer Users

- Residential customers
- Business customers
- Website visitors using web chat
- Mobile app users

### Internal Users

- Call-center agents
- Utility operations team
- Outage management support staff
- Field dispatch coordinators
- Service desk team

## Proposed 4-Month Delivery Plan

## Month 1: Discovery, Architecture, and Bot Foundation

### Objectives

- Understand outage reporting and call-center inquiry process.
- Identify common user intents.
- Define Copilot Studio conversation topics.
- Define backend data model.
- Design Power Automate orchestration flows.
- Establish development standards and repository structure.

### Key Activities

- Conduct process discovery workshops.
- Identify outage inquiry scenarios.
- Define bot personas and user journeys.
- Design conversation topics and fallback handling.
- Define Dataverse or SharePoint data model.
- Define API contract for outage lookup and ticket creation.
- Design integration approach using Power Automate, Azure Functions, and API Management.
- Prepare environment strategy for Dev, Test, UAT, and Prod.
- Create initial Copilot Studio prototype.

### Deliverables

- Solution architecture diagram.
- Conversation design document.
- Topic flow design.
- Data model design.
- API contract document.
- Initial Copilot Studio bot prototype.
- Development standards and naming conventions.

## Month 2: Bot Topics and Power Automate Flow Development

### Objectives

- Build core Copilot Studio topics.
- Build Power Automate cloud flows.
- Implement outage lookup and ticket creation.
- Implement logging and notification.

### Key Activities

- Build Copilot Studio topics:
  - Check Outage Status
  - Report Outage
  - Ticket Status
  - Restoration ETA
  - Planned Maintenance
  - Safety Emergency
  - Escalate to Agent
- Build Power Automate flows:
  - PA_CheckOutageStatus
  - PA_CreateOutageTicket
  - PA_GetTicketStatus
  - PA_SendCustomerNotification
  - PA_SafetyEscalation
  - PA_AuditLog
- Create Dataverse tables or SharePoint lists.
- Integrate bot topics with Power Automate actions.
- Build validation rules for ZIP code, account number, phone number, and service address.
- Send ticket confirmation by email.
- Send operations alert to Teams for safety incidents.

### Deliverables

- Copilot Studio bot with core topics.
- Power Automate flows for outage lookup and ticket creation.
- Dataverse/SharePoint logging layer.
- Notification flow.
- Safety escalation flow.
- Initial unit test results.

## Month 3: Backend Integration, Error Handling, and Testing

### Objectives

- Integrate with backend outage/ticketing APIs or mock APIs.
- Add Azure Function wrapper for custom logic.
- Secure APIs using API Management.
- Implement monitoring and exception handling.
- Perform end-to-end testing.

### Key Activities

- Build Azure Function API wrappers:
  - /api/outage/status
  - /api/outage/ticket
  - /api/ticket/status
  - /api/customer/validate
- Implement custom validation and transformation logic.
- Configure Azure API Management policies.
- Secure access with managed identity and Key Vault.
- Add retry handling and failure branches in Power Automate.
- Create test data for outage regions, tickets, and emergency scenarios.
- Execute unit testing, integration testing, and UAT test cycles.
- Capture failed flow runs and API errors.

### Deliverables

- Azure Function API wrapper.
- API Management façade.
- End-to-end working outage flow.
- Error handling framework.
- Test scenarios and test evidence.
- UAT-ready solution.

## Month 4: Pilot, Dashboard, Deployment, and Support Handover

### Objectives

- Complete pilot rollout with call-center users.
- Implement dashboard and operational reporting.
- Prepare production deployment.
- Deliver support runbook and knowledge transfer.

### Key Activities

- Pilot the bot with selected internal users.
- Improve responses and topic paths based on feedback.
- Build Power BI dashboard.
- Configure Application Insights and flow monitoring.
- Prepare deployment checklist.
- Prepare support runbook.
- Prepare KT and operational support documentation.
- Execute production readiness review.

### Deliverables

- Pilot-ready Copilot Studio bot.
- Power BI operational dashboard.
- Production deployment checklist.
- Support runbook.
- KT document.
- Final release package.

## Functional Requirements

## FR-001: Check Outage Status

The bot must allow users to check whether an outage exists for a given ZIP code, service address, account number, or ticket number.

### Input

- ZIP code
- Service address
- Account number
- Phone number
- Existing ticket number

### Output

- Outage status
- Impacted area
- Estimated restoration time
- Crew assignment status
- Outage cause, if available
- Ticket number, if applicable

## FR-002: Report New Outage

The bot must allow a user to report a new outage.

### Input

- Customer name
- Phone number
- Email address
- Service address
- Outage type
- Safety condition
- Medical dependency indicator, if applicable

### Output

- New outage ticket number
- Confirmation message
- Notification delivery status

## FR-003: Ticket Status Lookup

The bot must allow customers and call-center agents to check ticket status.

### Input

- Ticket number
- Account number
- Phone number

### Output

- Ticket status
- Created date/time
- Assigned queue
- Current update
- ETA, if available

## FR-004: Safety Escalation

The bot must detect emergency keywords and route the conversation through a high-priority safety path.

### Emergency Keywords

- Downed wire
- Sparks
- Burning smell
- Fire
- Transformer explosion
- Tree on power line
- Smoke
- Electrical hazard

### Expected Behavior

- Display immediate safety message.
- Create priority ticket.
- Send Teams alert to operations team.
- Log emergency event.
- Mark ticket as high priority.

## FR-005: Notifications

The system must notify customers and internal users.

### Channels

- Email
- SMS, if gateway is available
- Microsoft Teams
- Power Automate notification connector

### Notification Events

- Ticket created
- Ticket updated
- Restoration ETA changed
- Safety escalation created
- Ticket closed

## FR-006: Audit Logging

Every transaction must be logged.

### Audit Data

- Conversation ID
- User input type
- Intent/topic
- Flow name
- Flow status
- Ticket number
- Timestamp
- Error details
- Notification status

## Non-Functional Requirements

## Security

- Use Microsoft Entra ID for internal users.
- Use service accounts or managed identity for backend access where supported.
- Store secrets in Azure Key Vault.
- Do not store sensitive customer data in bot messages unless required.
- Apply least-privilege access.
- Apply DLP policies in Power Platform.

## Reliability

- Power Automate flows must include retry and error handling.
- Failed transactions must be logged.
- Safety escalation must fail safely and notify operations.
- API calls must return user-friendly error messages.

## Performance

- Outage lookup target response time: less than 5 seconds for normal requests.
- Ticket creation target response time: less than 10 seconds.
- Emergency escalation target response time: less than 5 seconds for alert creation.

## Maintainability

- Use consistent naming standards.
- Externalize environment-specific values.
- Use Terraform for Azure infrastructure.
- Use Power Platform solution packaging for bot, flows, and Dataverse artifacts.
- Document each flow and API.

## Observability

- Log API errors to Application Insights.
- Log bot and flow events to Dataverse or SharePoint.
- Build Power BI dashboard for operations.
- Configure alerts for failed critical flows.

## Recommended Technology Stack

## Microsoft Power Platform

- Microsoft Copilot Studio
- Power Automate cloud flows
- Dataverse
- SharePoint Online, optional
- Power BI
- Power Platform Solutions
- Power Platform pipelines or solution export/import

## Azure

- Azure Functions
- Azure API Management
- Azure Key Vault
- Azure Storage Account
- Azure Application Insights
- Azure Log Analytics Workspace
- Azure Service Bus, optional
- Azure Communication Services or third-party SMS gateway, optional

## DevOps and IaC

- Azure DevOps Repos
- Azure DevOps Pipelines
- Terraform
- Remote Terraform state in Azure Storage
- Azure service connection with workload identity federation, where available
- Power Platform CLI, pac
- Solution Checker

## Data Model

## Dataverse Tables

### OutageTicket

| Column | Type | Description |
|---|---|---|
| TicketNumber | Text | Unique outage ticket number |
| CustomerName | Text | Customer name |
| AccountNumber | Text | Utility account number |
| PhoneNumber | Text | Contact phone number |
| Email | Text | Contact email |
| ServiceAddress | Text | Service address |
| ZipCode | Text | ZIP code |
| OutageType | Choice | Full outage, partial outage, flickering lights, downed wire |
| Priority | Choice | Normal, High, Emergency |
| Status | Choice | Created, Assigned, In Progress, Restored, Closed |
| RestorationETA | DateTime | Estimated restoration time |
| Source | Choice | Web Chat, Mobile, Call Center, Agent Desktop |
| CreatedOn | DateTime | Created timestamp |
| UpdatedOn | DateTime | Last update timestamp |

### CustomerInquiry

| Column | Type | Description |
|---|---|---|
| InquiryId | Text | Unique inquiry ID |
| ConversationId | Text | Bot conversation ID |
| Intent | Text | Topic/intent matched |
| InputChannel | Text | Web, Mobile, Agent |
| RequestPayload | Multiline Text | Request summary |
| ResponseSummary | Multiline Text | Bot response summary |
| FlowStatus | Text | Success/Failed |
| ErrorMessage | Multiline Text | Error details |
| CreatedOn | DateTime | Created timestamp |

### NotificationLog

| Column | Type | Description |
|---|---|---|
| NotificationId | Text | Unique notification ID |
| TicketNumber | Text | Related ticket |
| Channel | Choice | Email, SMS, Teams |
| Recipient | Text | Recipient address |
| Status | Choice | Sent, Failed, Pending |
| MessageSummary | Text | Notification content summary |
| SentOn | DateTime | Sent timestamp |

### EscalationQueue

| Column | Type | Description |
|---|---|---|
| EscalationId | Text | Unique escalation ID |
| TicketNumber | Text | Related ticket |
| EscalationType | Choice | Safety, SLA, API Failure |
| Priority | Choice | High, Emergency |
| AssignedGroup | Text | Operations queue |
| Status | Choice | Open, Acknowledged, Resolved |
| CreatedOn | DateTime | Created timestamp |

## Power Automate Flow Design

## PA_CheckOutageStatus

### Trigger

- Called from Copilot Studio topic.

### Inputs

- zipCode
- serviceAddress
- accountNumber
- phoneNumber
- channel

### Steps

1. Validate required inputs.
2. Normalize service address using Azure Function.
3. Call outage status API through API Management.
4. Parse response.
5. Write inquiry log to Dataverse.
6. Return formatted response to Copilot Studio.

### Output

- outageFound
- outageStatus
- restorationETA
- crewStatus
- ticketNumber
- responseMessage

## PA_CreateOutageTicket

### Trigger

- Called from Copilot Studio topic.

### Inputs

- customerName
- phoneNumber
- email
- serviceAddress
- zipCode
- outageType
- safetyIndicator
- channel

### Steps

1. Validate customer and service address.
2. Check duplicate outage/ticket.
3. Create outage ticket through ticketing API.
4. Store ticket in Dataverse.
5. Send confirmation notification.
6. Return ticket confirmation to Copilot Studio.

### Output

- ticketCreated
- ticketNumber
- ticketStatus
- notificationStatus
- responseMessage

## PA_SafetyEscalation

### Trigger

- Called from Copilot Studio Safety Emergency topic.

### Inputs

- customerName
- serviceAddress
- phoneNumber
- emergencyType
- description
- channel

### Steps

1. Immediately return safety message to bot.
2. Create high-priority ticket.
3. Add emergency flag.
4. Send Teams alert to operations group.
5. Write escalation record.
6. Send confirmation message.

### Output

- escalationCreated
- ticketNumber
- operationAlertStatus
- responseMessage

## PA_GetTicketStatus

### Trigger

- Called from Copilot Studio topic.

### Inputs

- ticketNumber
- accountNumber
- phoneNumber

### Steps

1. Validate ticket lookup criteria.
2. Query ticket status API.
3. Format current status.
4. Log inquiry.
5. Return response to Copilot Studio.

## Copilot Studio Topic Design

## Topic: Check Outage Status

### Trigger Phrases

- Is there an outage in my area?
- My power is out.
- Check outage status.
- Do we have power outage near me?
- When will power be restored?

### Conversation Steps

1. Ask for ZIP code or service address.
2. Ask for account number if needed.
3. Confirm user input.
4. Call PA_CheckOutageStatus.
5. Display status and ETA.
6. Ask if user wants notifications.

## Topic: Report Outage

### Trigger Phrases

- Report outage.
- I lost power.
- My lights are out.
- I need to create an outage ticket.

### Conversation Steps

1. Collect customer name.
2. Collect address.
3. Collect phone/email.
4. Ask outage type.
5. Ask safety questions.
6. Call PA_CreateOutageTicket or PA_SafetyEscalation.
7. Return ticket number.

## Topic: Safety Emergency

### Trigger Phrases

- Downed wire.
- I see sparks.
- Burning smell.
- Transformer exploded.
- Tree fell on power line.

### Conversation Steps

1. Provide safety message immediately.
2. Collect minimum required location/contact information.
3. Call PA_SafetyEscalation.
4. Notify operations team.
5. Confirm emergency ticket number.

## Topic: Ticket Status

### Trigger Phrases

- Check my ticket.
- Ticket status.
- What happened to my outage report?
- Do you have an update?

### Conversation Steps

1. Ask for ticket number.
2. Validate contact information if needed.
3. Call PA_GetTicketStatus.
4. Return current ticket status.

## API Design

## Azure Function Endpoints

### GET /api/outage/status

#### Query Parameters

- zipCode
- serviceAddress
- accountNumber

#### Response

```json
{
  "outageFound": true,
  "area": "Atlanta, GA",
  "status": "Crew Assigned",
  "restorationETA": "2025-03-10T19:30:00Z",
  "cause": "Storm related equipment damage",
  "ticketNumber": "OUT-293847"
}
```

### POST /api/outage/ticket

#### Request

```json
{
  "customerName": "John Smith",
  "phoneNumber": "4045551234",
  "email": "john@example.com",
  "serviceAddress": "123 Main St, Atlanta, GA",
  "zipCode": "30301",
  "outageType": "Complete Outage",
  "priority": "Normal",
  "description": "Power is out at home"
}
```

#### Response

```json
{
  "ticketCreated": true,
  "ticketNumber": "OUT-300101",
  "status": "Created",
  "message": "Your outage ticket has been created."
}
```

### GET /api/ticket/status

#### Query Parameters

- ticketNumber
- accountNumber

#### Response

```json
{
  "ticketNumber": "OUT-300101",
  "status": "In Progress",
  "crewStatus": "Dispatched",
  "restorationETA": "2025-03-10T21:00:00Z",
  "lastUpdate": "Crew is investigating transformer issue."
}
```

## Repository Structure

```text
power-outage-assistant/
├── README.md
├── claud.md
├── Codex.md
├── docs/
│   ├── architecture.md
│   ├── conversation-design.md
│   ├── data-model.md
│   ├── api-contracts.md
│   ├── test-plan.md
│   └── support-runbook.md
├── power-platform/
│   ├── solutions/
│   │   ├── OutageAssistant_unmanaged.zip
│   │   └── OutageAssistant_managed.zip
│   ├── flows/
│   ├── copilot/
│   └── dataverse/
├── src/
│   └── functions/
│       ├── OutageApi/
│       ├── CustomerValidation/
│       └── TicketApi/
├── infra/
│   └── terraform/
│       ├── modules/
│       │   ├── resource-group/
│       │   ├── storage/
│       │   ├── key-vault/
│       │   ├── function-app/
│       │   ├── app-insights/
│       │   ├── api-management/
│       │   └── power-platform/
│       ├── envs/
│       │   ├── dev/
│       │   ├── test/
│       │   ├── uat/
│       │   └── prod/
│       └── backend/
├── pipelines/
│   ├── azure-pipelines-infra.yml
│   ├── azure-pipelines-app.yml
│   ├── azure-pipelines-powerplatform.yml
│   └── templates/
└── tests/
    ├── postman/
    ├── flow-test-cases/
    └── uat-scripts/
```

## Development Standards

## Naming Conventions

### Power Automate

- PA_CheckOutageStatus
- PA_CreateOutageTicket
- PA_GetTicketStatus
- PA_SendCustomerNotification
- PA_SafetyEscalation
- PA_AuditLog

### Azure Functions

- func-outage-dev-eastus
- func-outage-test-eastus
- func-outage-uat-eastus
- func-outage-prod-eastus

### API Management

- apim-outage-dev-eastus
- apim-outage-test-eastus
- apim-outage-uat-eastus
- apim-outage-prod-eastus

### Key Vault

- kv-outage-dev-eus
- kv-outage-test-eus
- kv-outage-uat-eus
- kv-outage-prod-eus

### Storage

- stoutagedev001
- stoutagetest001
- stoutageuat001
- stoutageprod001

## Branching Strategy

```text
main          production-ready code
release/*     release candidate branches
develop       integration branch
feature/*     feature development
bugfix/*      defect fixes
hotfix/*      production fixes
```

## Acceptance Criteria

- User can check outage status through Copilot Studio.
- User can create an outage ticket.
- User can check ticket status.
- Emergency scenarios create high-priority tickets and Teams alerts.
- Power Automate flows log successful and failed transactions.
- Azure Functions expose working API endpoints.
- API Management secures backend access.
- Power BI dashboard shows ticket and bot usage metrics.
- Terraform provisions Azure infrastructure for all environments.
- CI/CD pipeline deploys infrastructure and function code.
- Power Platform solution is exportable/importable across environments.

## Testing Strategy

## Unit Testing

- Test Power Automate expressions and branches.
- Test Azure Function endpoints with mock payloads.
- Test API Management policy behavior.
- Test Dataverse table creation and required fields.

## Integration Testing

- Copilot Studio to Power Automate.
- Power Automate to Azure Functions.
- Azure Functions to mock outage/ticket APIs.
- Power Automate to Dataverse.
- Power Automate to Teams/email notification.

## UAT Testing

- Customer outage lookup.
- New outage ticket creation.
- Existing ticket status lookup.
- Emergency safety escalation.
- Planned maintenance inquiry.
- Call-center agent mode.

## Operational Metrics

- Bot containment rate.
- Number of outage inquiries.
- Number of tickets created.
- Average ticket creation time.
- Failed flow runs.
- Safety escalation count.
- Notification success rate.
- API latency.
- SLA compliance.

## Risks and Mitigation

| Risk | Mitigation |
|---|---|
| Backend outage API unavailable | Use fallback message and log failed lookup |
| Flow failure during emergency | Send direct Teams alert and create escalation log |
| Duplicate tickets | Check existing outage before ticket creation |
| Sensitive customer data exposure | Mask PII and apply DLP policies |
| Long response time | Use optimized API wrapper and avoid unnecessary flow steps |
| Deployment inconsistency | Use Terraform and solution-based ALM |

## Definition of Done

A feature is complete when:

- Conversation topic is built and tested.
- Required flow is developed and connected.
- Error handling is implemented.
- Audit logging is implemented.
- Test cases are passed.
- Documentation is updated.
- Deployment artifact is created.
- Code and solution changes are reviewed.

## Final Outcome

At the end of 4 months, the project delivers a pilot-ready outage assistant that supports customer outage lookup, outage ticket creation, emergency escalation, customer notifications, operational logging, and dashboard reporting using Copilot Studio, Power Automate, Dataverse/SharePoint, Azure Functions, API Management, and Terraform-provisioned Azure infrastructure.

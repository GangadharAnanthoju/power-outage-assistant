# Power Outage Assistant

Power Outage Information and Ticketing Assistant built with Microsoft Copilot Studio, Power Automate, Dataverse or SharePoint, Azure Functions, API Management, Power BI, Terraform, and Azure DevOps.

## Goal

This project demonstrates an enterprise-style outage assistant for utility customers and call-center agents. The assistant will support outage status lookup, outage ticket creation, ticket status checks, emergency safety escalation, customer notifications, audit logging, and operational reporting.

## Planned Capabilities

- Copilot Studio conversational assistant
- Power Automate orchestration flows
- Dataverse or SharePoint tracking layer
- Azure Functions API wrapper
- API Management facade
- Terraform infrastructure provisioning
- Azure DevOps CI/CD pipelines
- Power BI operational dashboard
- Monitoring, alerting, and support runbooks

## Current Build Progress

- Created Copilot Studio agent: `Power Outage Assistant`
- Added agent to Power Platform solution: `OutageAssistant`
- Created and tested core topics
- Connected core topics to Power Automate mock flows
- Created Dataverse `Outage Ticket` table and confirmed ticket row creation
- Created Dataverse `Customer Inquiry` table and confirmed inquiry row creation
- Created Dataverse `Escalation Queue` table and confirmed safety escalation row creation
- Created Dataverse `Notification Log` table and confirmed mock notification row creation
- Created Dataverse `Bot Audit Log` table and confirmed audit row creation
- Verified current agent, flows, and Dataverse tables are included in the `OutageAssistant` solution
- Exported unmanaged solution package: `OutageAssistant_1_0_0_0.zip`
- Unpacked unmanaged solution into `power-platform/unpacked/`
- Repacked unmanaged solution source into `OutageAssistant_repacked_unmanaged.zip`

## Branching

- `dev`: active development
- `prod`: production-ready release branch

## Project Docs

- `CODEX.md`: complete development lifecycle and CI/CD guide
- `CLAUDE.md`: business requirements, data model, flow design, and delivery plan
- `docs/power-platform-alm.md`: Power Platform solution export, unpack, pack, and promotion notes

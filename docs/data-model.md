# Data Model

This document defines the tracking entities for outage inquiries, outage tickets, notifications, escalations, and bot audit logs.

## Planned Tables

- OutageTicket
- CustomerInquiry
- NotificationLog
- EscalationQueue
- BotAuditLog

## Current Dataverse Progress

The project is using Dataverse as the enterprise data layer.

| Table | Status | Used By |
|---|---|---|
| Outage Ticket | Created and tested | `PA_CreateOutageTicket` |
| Customer Inquiry | Created and tested | `PA_CheckOutageStatus` |
| Escalation Queue | Created and tested | `PA_SafetyEscalation` |
| Notification Log | Created and tested | `PA_CreateOutageTicket` |
| Bot Audit Log | Created and tested | `PA_CreateOutageTicket` |

## Outage Ticket

Purpose: store outage reports created through the assistant.

Current write path:

```text
Report Outage topic
  -> PA_CreateOutageTicket
  -> Outage Ticket Dataverse row
  -> Notification Log Dataverse row
  -> Bot Audit Log Dataverse row
```

Core columns:

- Ticket Number
- Customer Name
- Phone Number
- Email
- Service Address
- ZIP Code
- Outage Type
- Safety Condition
- Priority
- Status
- Restoration ETA
- Source

## Notification Log

Purpose: track customer and operations notifications, including mocked notifications during prototype development.

Current write path:

```text
Report Outage topic
  -> PA_CreateOutageTicket
  -> Notification Log Dataverse row
```

Core columns:

- Notification ID
- Ticket Number
- Channel
- Recipient
- Status
- Message Summary
- Flow Name
- Source

## Customer Inquiry

Purpose: log informational user inquiries, even when no outage ticket is created.

Current write path:

```text
Check Outage Status topic
  -> PA_CheckOutageStatus
  -> Customer Inquiry Dataverse row
```

Core columns:

- Inquiry ID
- Conversation ID
- Intent
- Input Channel
- Request Summary
- Response Summary
- Flow Name
- Flow Status
- Error Message
- Related Ticket Number

## Escalation Queue

Purpose: track high-priority safety and support escalations.

Current write path:

```text
Safety Emergency topic
  -> PA_SafetyEscalation
  -> Escalation Queue Dataverse row
```

Core columns:

- Escalation ID
- Ticket Number
- Escalation Type
- Priority
- Assigned Group
- Status
- Hazard Location
- Phone Number
- Description
- Source

## Bot Audit Log

Purpose: track bot and flow events for audit, troubleshooting, and operational review.

Current write path:

```text
Report Outage topic
  -> PA_CreateOutageTicket
  -> Bot Audit Log Dataverse row
```

Core columns:

- Audit ID
- Conversation ID
- Topic Name
- Flow Name
- Event Type
- Input Summary
- Output Summary
- Status
- Error Message
- Source

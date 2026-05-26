# Architecture

This document will describe the end-to-end architecture for the Power Outage Assistant.

## Target Flow

Customers and call-center agents interact with Copilot Studio. Copilot Studio calls Power Automate cloud flows, which coordinate Dataverse or SharePoint records, Azure Functions, API Management, notifications, and monitoring.


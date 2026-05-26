# Deployment Guide

This document describes how to deploy infrastructure, Azure Functions, API Management configuration, and Power Platform solution artifacts.

## Environments

- Dev
- Prod

## Power Platform Solution Deployment

Power Platform components are packaged through the `OutageAssistant` solution.

Current source-control flow:

```text
Export unmanaged solution from Dev
  -> Save ZIP under power-platform/solution
  -> Unpack into power-platform/unpacked
  -> Review changes in Git
```

Production flow later:

```text
Pack managed solution
  -> Import managed solution into Prod
  -> Configure connection references
  -> Configure environment variables
  -> Turn on flows
  -> Publish Copilot Studio agent
  -> Run smoke tests
```

For detailed ALM notes, see:

```text
docs/power-platform-alm.md
```

# Power Platform ALM

This document explains how the Power Platform solution moves from Dev to source control and later to Prod.

## Why ALM Matters

ALM means Application Lifecycle Management.

For this project, ALM ensures Copilot Studio topics, Power Automate flows, Dataverse tables, connection references, and environment variables are packaged and moved through a controlled process instead of being recreated manually in each environment.

## Solution Strategy

The Power Platform solution is:

```text
OutageAssistant
```

Development happens in Dev as an unmanaged solution. Production should receive a managed solution.

| Solution Type | Use | Notes |
|---|---|---|
| Unmanaged | Dev/source control | Editable developer package. |
| Managed | Prod deployment | Locked release package for production-like environments. |

## Current Manual ALM Flow

```text
Build in Dev
  -> Add components to OutageAssistant solution
  -> Publish all customizations
  -> Export unmanaged solution ZIP
  -> Save ZIP under power-platform/solution
  -> Unpack ZIP under power-platform/unpacked
  -> Review and commit source files
```

## Current Export

```text
power-platform/solution/OutageAssistant_1_0_0_0.zip
```

Export type:

```text
Unmanaged
```

## Why Keep the ZIP?

The ZIP is the official package exported from Power Platform.

It is useful for:

- Manual backup
- Manual import testing
- Repacking comparison
- Release artifact history

However, the ZIP is mostly opaque to Git.

## Why Unpack the ZIP?

Unpacking turns the solution package into readable source files.

The unpacked folder is:

```text
power-platform/unpacked/
```

It contains solution components such as:

```text
botcomponents/
bots/
Entities/
Workflows/
Other/
```

This lets Git show meaningful changes, such as:

- A Copilot Studio topic changed
- A Power Automate flow changed
- A Dataverse table changed
- A connection reference changed
- A solution setting changed

## Unpack Command

Use the helper script:

```powershell
.\scripts\unpack-power-platform-solution.ps1
```

Equivalent PAC command:

```powershell
pac solution unpack `
  --zipfile power-platform/solution/OutageAssistant_1_0_0_0.zip `
  --folder power-platform/unpacked `
  --packagetype Unmanaged
```

## Local PAC Note

Global `pac` installation had issues in this environment, so this repo uses a local PAC executable extracted from the Power Platform Tools VS Code extension package:

```text
.tools/pac/tools/pac.exe
```

The `.tools/` folder is ignored by Git.

## Pack Flow

A pipeline or local script can pack the unpacked source back into a solution ZIP:

```text
power-platform/unpacked
  -> pack
  -> solution ZIP
```

Example:

```powershell
.\scripts\pack-power-platform-solution.ps1
```

Equivalent PAC command:

```powershell
pac solution pack `
  --folder power-platform/unpacked `
  --zipfile power-platform/solution/OutageAssistant_repacked_unmanaged.zip `
  --packagetype Unmanaged
```

## Managed Package Note

The first export was unmanaged only:

```text
OutageAssistant_1_0_0_0.zip
```

Because the source folder was unpacked from an unmanaged export, PAC can pack it back as unmanaged.

Attempting to pack it directly as managed fails with:

```text
Solution package type did not match requested type.
```

For Prod, use one of these approaches later:

1. Export a managed solution package from Power Platform.
2. Export/unpack both managed and unmanaged metadata where supported, then pack managed.
3. Let the CI/CD pipeline create the managed solution package using Power Platform build tasks.

## Interview Explanation

Use this explanation:

```text
I used Power Platform Solutions for ALM. I exported the unmanaged solution from Dev and unpacked it into source-controlled files so Copilot Studio topics, Power Automate flows, and Dataverse schema changes can be reviewed in Git. For production, the same source can be packed as a managed solution and imported into Prod through a release pipeline.
```

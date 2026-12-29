---
title: "Validate upstream API contracts in .NET"
date: 2026-12-05
description: "Catch integration-breaking payload changes before they silently corrupt your own API contract."
categories: ["dotnet"]
tags: ["C#", "API Design", "JSON"]
draft: false
---
A reverse proxy that transforms upstream JSON into your own API contract is more than a pass-through. It becomes a boundary between two independently evolving systems.

## Validate at the boundary

Separate three responsibilities:

1. Deserialize the upstream contract.
2. Validate required properties and business constraints.
3. Map it to your own stable response type.

In .NET 8, required members and explicit validation can catch missing values. A JSON Schema validator is useful when the upstream contract is maintained as a schema.

```csharp
public sealed record UpstreamEvent
{
    public required string Id { get; init; }
    public required string Name { get; init; }
}
```

Required members detect missing properties, not necessarily invalid or null values. Validate semantic constraints separately.

## Handle failures deliberately

Treat contract violations as upstream dependency failures. Return a controlled error, log the failing field and correlation ID, avoid logging sensitive payload data, and alert on repeated violations.

## Test for drift

Store representative upstream fixtures. Add cases for missing fields, unexpected types and null values. Keep the mapping tests independent of the network.

**Takeaway:** Validate upstream data at its boundary, not after it has become your own public contract.

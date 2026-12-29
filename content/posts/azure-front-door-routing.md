---
title: "Azure Front Door: routing requests to the right API"
date: 2026-12-06
description: "Understand the difference between DNS resolution, edge routing and an application endpoint."
categories: ["Azure"]
tags: ["Azure Front Door", "Networking", "Cloud"]
draft: false
---
Imagine an event platform with two services: Events and Sessions. Clients connect to a single domain while each service can be deployed independently.

## DNS versus routing

DNS resolves the hostname. It does not resolve a URL path such as `/events/getall`. After the connection reaches the edge, Azure Front Door can match the request path and route it to an origin group.

| Request path | Example origin |
| --- | --- |
| /events/* | Events API |
| /sessions/* | Sessions API |

In Azure Front Door, the route configuration connects the domain and matching path patterns to an origin group. An origin may be a backend application or load balancer.

## Design questions

- What happens when an origin is unhealthy?
- Is the origin protected against direct public access?
- Which responses can be safely cached?
- Does every request have a correlation ID?

Cloud edge routing is not a substitute for authentication, authorization or application-level resilience.

**Takeaway:** DNS gets the client to the edge; routing gets the request to the service.

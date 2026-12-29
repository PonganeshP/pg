---
title: "Cache-aside: choosing a consistency strategy"
date: 2026-12-07
description: "Reason about Redis, cache invalidation and failure modes from first principles."
categories: ["System Design"]
tags: ["Redis", "Caching", "Distributed Systems"]
draft: false
---
Database reads are often expensive relative to repeated reads from a cache such as Redis. Cache-aside changes the read path without requiring the cache to become the source of truth.

## Read path

1. Retrieve the value from the cache.
2. On a miss, query the database.
3. Store the retrieved value with a bounded expiry.
4. Return the result.

## Write path

Commit the database transaction first, then invalidate the affected cache key. This approach reduces stale reads, but does not eliminate races between concurrent readers and writers.

For stricter consistency, consider versioned entries, reliable invalidation events and clear expiry rules. The correct choice depends on the business cost of stale data.

## Resilience

The cache should not become an unconditional dependency for every read. Bound timeouts, limit concurrent fallback reads and prevent a cache outage from overwhelming the database.

**Takeaway:** A cache is an optimization. The consistency contract should be explicit before adding it.

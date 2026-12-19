## NexUtils-Cache
<sup>the *NexUtils-Cache package*, part of **TSF-nexutils**, member of the **tiny-frameworks** family</sup>

---

[`NexUtils-Cache`](packages/NexCache.pck.st) is a lightweight, thread-safe,
zero-dependency **LRU (Least Recently Used) Cache** with **TTL (Time-To-Live) expiration**,
**loader pattern support**, and **JSON persistence** for Cuis Smalltalk. Designed for high-performance
and low-overhead applications, combining an $O(1)$ `Dictionary` lookup with a
doubly-linked list (`NexLRUList`) using sentinel nodes.

---

## Features

- **$O(1)$ LRU Eviction:** Automatically evicts the least recently used item when capacity is reached.
- **TTL Expiration:** Supports duration-based item expiration with lazy eviction on access.
- **Thread-Safe:** All read and write operations are synchronized using a Smalltalk `Mutex`.
- **Loader Pattern:** Seamless `at:ifAbsentPut:` and `at:ifAbsentPut:fallback:` support via Smalltalk blocks.
- **Background Cleanup:** Optional background process (`Process`) to proactively remove expired entries.
- **JSON Persistence:** Export and import cache contents to disk using standard ISO-8601 timestamps compatible with Cuis `Json`.
- **Fully Tested:** Covered by a comprehensive SUnit test suite (`NexLRUCacheTest`).

---

## Installation

```smalltalk
Feature require: 'NexCache'.

"With Test included"
Feature require: 'NexCacheTests'.
```

or 

Open a Cuis Smalltalk image an FileIn the [`NexUtils-Cache`](packages/NexCache.pck.st) package
into your Cuis Smalltalk image.

---

## Usage

### Basic Operations

```smalltalk
"Initialize a cache with capacity of 100 items and a 5-minute TTL"
cache := NexLRUCache new initializeCapacity: 100 ttl: 5 minutes.

"Store a value"
cache at: 'user:101' put: 'Georg'.

"Retrieve a value"
name := cache at: 'user:101'. "Returns 'Georg'"
missing := cache at: 'unknown'. "Returns nil"

"Remove a value manually"
cache removeKey: 'user:101'.

"Clear the entire cache"
cache removeAll.
```

### Background Cleanup Process

By default, expired items are evicted lazily upon access (`at:`). To periodically purge
expired entries from memory in the background—for example, every 5 minutes:

```smalltalk
"Start background cleanup running every 5 minutes"
cache startCleanupEvery: 5 minutes.

"Stop the background process when done (e.g., on shutdown or teardown)"
cache stopCleanup.
```

---

## License

See the [cuis-smalltalk repository](README.md) for organizational information, licensing, contribution and security policies.

---




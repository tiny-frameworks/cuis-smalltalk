
[![Cuis Version](https://img.shields.io/badge/Cuis-7.9%2B-blue.svg)](https//cuis.st) [![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](./LICENSE) [![Dependencies](https://img.shields.io/badge/dependencies-less-brightgreen.svg)](#)

| | |
|----|----|
|![TSF NexUtils Logo](nexutils.png)| ***TSF-nexutils***<br>Modular, reusable Smalltalk utilities and libraries for Cuis applications and services |

<sup>***TSF*** stands for ***Tiny Smalltalk Framework*** — minimalistic tools for robust applications</sup>

---

### Repository

This project is developed and maintained on Codeberg.

* **Canonical repository:** [https://codeberg.org/tiny-frameworks/Cuis-Smalltalk](https://codeberg.org/tiny-frameworks/Cuis-Smalltalk)
* **GitHub mirror:** [https://github.com/tiny-frameworks/Cuis-Smalltalk](https://github.com/tiny-frameworks/Cuis-Smalltalk)

---

## Overview

NexUtils is a collection of small, focused, reusable components for Cuis Smalltalk
applications and services. Its modules provide common building blocks for logging,
JSON-RPC, peer-to-peer communication, and other application infrastructure.

---

## Components

* [NexUtils-Cache](readme-cache.md)  
A lightweight, thread-safe, zero-dependency LRU-Cache with TTL (Time-To-Live) expiration,
loader pattern support and JSON persistence.

* [NexUtils-Logger](readme-logger.md)  
A lightweight logging framework for Cuis applications. NexUtils-Logger uses `NexLockFile`
where file-based synchronization is required.

* [NexUtils-RFC6455](readme-rfc6455.md)  
A lightweight, RFC 6455-compliant WebSocket (Version 13) client and server implementation for Cuis Smalltalk (`WebClient-Core`), modernized from the legacy `WebSocket07` baseline.
 
* []NexUtils-P2P](readme-p2p.md)  
A Peer-to-peer communication infrastructure for Cuis applications.

---

## Installation

NexUtils packages are managed as standard Cuis packages. The repository can be loaded into
a Cuis image using standard Cuis actions. See the individual component README files
for component-specific installation and usage information.

Clone the canonical repository or the mirror:

```text
git clone https://codeberg.org/tiny-frameworks/Cuis-Smalltalk.git
# or
git clone https://github.com/tiny-frameworks/Cuis-Smalltalk.git

```

Then open a Cuis image, open a **Workspace**, and load the desired package using the Feature
require directive: 

```smalltalk
"Example: Load NexCache"
Feature require: 'NexCache'.
```

or use Cuis FileList Menue to FileIn:
```text
 WorldMenu -> Open -> File List
```

---

## Repository Structure

```text
Cuis-Smalltalk
├── packages
│   ├── NexCache.pck.st
│   ├── NexCacheTests.pck.st
│   ├── NexLogging.pck.st
│   ├── NexLoggingTests.pck.st
│   ├── NexP2P.pck.st
│   ├── NexP2PTests.pck.st
│   │
│   ├── WebClient.pck.st
│   └── Tests-WebClient.pck.st
│
│
├── readme.md
├── readme-cache.md
├── readme-logger.md
├── readme-p2p.md
└── readme-rfc6455.md
```

---

## Organizational & Standards

* **Copyright:** © 2026 Georg Hagn.
* **Repository:** `codeberg.org/tiny-frameworks/Cuis-Smalltalk`
* **License:** Apache License, Version 2.0.

*TSF-nexutils is an independent open-source project and is not affiliated with any corporation of a similar name.*

---

## Contact & Support

For inquiries, architectural discussions, or security issues, please contact:

📧 **georghagn [at] tiny-frameworks.io**

---

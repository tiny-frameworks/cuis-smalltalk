|[![Pharo Version](https://img.shields.io/badge/Cuis-7.9%2B-blue.svg)](https://pharo.org)|[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](./LICENSE) [![Dependencies](https://img.shields.io/badge/dependencies-less-brightgreen.svg)](#)|
|----|----|
|![TSF NexUtils Logo](nexutils.png)| ***TSF-nexutils***<br>Modular, reusable Smalltalk utilities and libraries for Cuis applications and services |

<sup>***TSF*** stands for ***Tiny Smalltalk Framework*** — minimalistic tools for robust applications</sup>

---

### Repository

This project is developed and maintained on Codeberg.

**Canonical repository:**

> https://codeberg.org/tiny-frameworks/Cuis-Smalltalk

GitHub is an automated mirror of the Codeberg repository:

**GitHub mirror:**

> https://github.com/tiny-frameworks/Cuis-Smalltalk

---

## Overview

NexUtils is a collection of small, focused, reusable components for Cuis Smalltalk applications and services. Its modules provide common building blocks for logging, JSON-RPC, peer-to-peer communication, and other application infrastructure.


---

## Components

* [NexUtils-Core](readme-core.md)
Basic, reusable utilities. Currently contains:
    * **NexLockFile** — file-based locking for coordinating access between processes. The component is designed to be useful independently and is not tied to the other NexUtils packages.

* [NexUtils-Logging](readme-logger.md)
A lightweight logging framework for Cuis applications. NexUtils-Logging uses `NexLockFile` where file-based synchronization is required.

* [NexUtils-P2P](readme-p2p.md)
Peer-to-peer communication infrastructure for Cuis applications.

---

## Tests

The components have corresponding test packages:

* `NexUtils-Core-Tests`
* `NexUtils-Logging-Tests`
* `NexUtils-P2P-Tests`

Core component tests are currently part of the corresponding component's development.

---

## Installation

NexUtils packages are managed as standard Cuis packages. The repository can be loaded into a Cuis image using standard Cuis actions
See the individual component README files for component-specific installation and usage information.

```text
git clone http://codeberg.org/tiny-frameworks/Cuis-Smalltalk.git
# or
git clone http://github.com/tiny-frameworks/Cuis-Smalltalk.git

```
Then open a Cuis Image and 

```smalltalk

	baseline: 'NexUtils'; 
	repository: 'codeberg.org/tiny-frameworks/nexutils-st/src';
	onWarning: [ :warning | 
		(warning isKindOf: MCMergeOrLoadWarning) 
		ifTrue: [ warning load ] ifFalse: [ warning resume ] 
	]; 
	load.
```

---

## Repository Structure

```text
Cuis-Smalltalk
├── packages
│   ├── NexCore
│   ├── NexLogging
│   ├── NexLoggingTests
│   ├── NexP2P
│   └── NexP2PTests
│
├── readme.md
├── readme-lockfile.md
├── readme-logger.md
└── readme-p2p.md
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


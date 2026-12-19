## NexUtils-Logger
<sup>the *NexUtils-Logger package*, part of **TSF-nexutils**, member of the **tiny-frameworks** family</sup>

---

[`NexUtils-Logger`](packages/NexLogger.pck.st) is a lightweight, high-performance, structured logging framework
for **Cuis Smalltalk**. Inspired by modern structured loggers (such as Go's `log/slog`), `NexLogger` 
provides level filtering, customizable formatters (Plain Text & JSON), multiple log appenders,
thread-safe file locking, and non-blocking asynchronous logging.

---

## Features

* **Structured & Traditional Logging:** Supports simple string messages, block-based lazy evaluation, and structured key-value payloads.
* **Multiple Appenders:**
* `NexTranscriptAppender`: Output to the interactive Smalltalk System Transcript.
* `NexFileAppender`: Persist logs to disk using an Open-Write-Close strategy for rotation compatibility.
* `NexMemoryAppender`: In-memory log collection (ideal for testing and assertion checks).
* `NexAsyncAppender`: Non-blocking decorator appender powered by a background `SharedQueue` worker process.

* **Pluggable Formatters:**
* `NexDefaultLogFormatter`: Human-readable text format (`[LEVEL] Message (key1=value1)`).
* `NexJsonLogFormatter`: Single-line JSON representation with Unix timestamps.

* **Cross-Process File Locking:** `NexLockFile` prevents write conflicts across multiple Smalltalk/OS instances with stale-lock detection.

---

## Installation

```smalltalk
Feature require: 'NexLogger'.

"With Test included"
Feature require: 'NexLoggerTests'.
```

or 

Open a Cuis Smalltalk image an FileIn the [`NexUtils-Logger`](packages/NexLogger.pck.st) package into your Cuis Smalltalk image.

---

## Quick Start

### Basic Usage

By default, creating a new logger instance logs to the System Transcript at the `#INFO` level:

```smalltalk
| log |
log := NexLogger new.

log info: 'Application started'.
log warn: 'Memory usage high'.
log error: 'Failed to connect to backend'.

```

### Structured Logging with Payloads

Pass a `Dictionary` or an `Array` of `Associations` as a structured payload:

```smalltalk
log := NexLogger new.

"Using Associations array"
log info: 'Peer connected' payload: { #peerId -> 'node-42' . #ip -> '192.168.1.10' }.

"Using Dictionary"
log debug: 'Database query executed' payload: (Dictionary newFrom: { #rows -> 150 . #durationMs -> 12 }).

```

---

## Log Levels

Log levels are ordered hierarchically:

1. `#DEBUG` (10)
2. `#INFO` (20)
3. `#WARN` (30)
4. `#ERROR` (40)
5. `#FATAL` (50)

Set the active level on a logger instance:

```smalltalk
log := NexLogger new.
log level: #WARN.

log info: 'This will be ignored'.
log warn: 'This will be logged'.

```

---

## Appenders & Configuration

### File Appender

Write logs directly to disk using Cuis `FileEntry` / `DirectoryEntry`:

```smalltalk
| fileAppender log |
fileAppender := NexFileAppender newOn: 'app.log' asFileEntry.

"Optional: Enable inter-process file locking"
fileAppender useLocking: true.

log := NexLogger new.
log addAppender: fileAppender.
log info: 'Logging to app.log'.

```

### Asynchronous Appender (High-Throughput)

Wrap any appender with `NexAsyncAppender` to move I/O operations off critical execution paths (e.g., UI or network handlers):

```smalltalk
| syncAppender asyncAppender log |
syncAppender := NexFileAppender newOn: 'server.log' asFileEntry.
asyncAppender := NexAsyncAppender decorate: syncAppender.

log := NexLogger new.
log addAppender: asyncAppender.

log info: 'Non-blocking I/O write'.

"Flush queued records before application shutdown"
asyncAppender flush.

```

---

## Formatters

### JSON Formatter

Format log records as structured JSON lines:

```smalltalk
| appender log |
appender := NexTranscriptAppender new.
appender formatter: NexJsonLogFormatter new.

log := NexLogger new.
log addAppender: appender.
log info: 'User login' payload: { #userId -> 101 }.

```

**Output:**

```json
{"level":"INFO","unixTS":1787671182,"message":"User login","payload":{"userId":101}}

```

### Global Formatter Helper

Apply a single formatter to all appenders attached to a logger:

```smalltalk
log := NexLogger new.
log addAppender: NexTranscriptAppender new.
log addAppender: (NexFileAppender newOn: 'out.log' asFileEntry).

"Sets NexJsonLogFormatter on all registered appenders"
log formatter: NexJsonLogFormatter new.

```

---

## License

See the [cuis-smalltalk repository](README.md) for organizational information, licensing, contribution and security policies.

---

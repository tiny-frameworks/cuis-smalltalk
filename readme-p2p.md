
## >>> Under Heavy development <<<

## NexUtils-P2P
<sup>the *NexUtils-P2P package*, part of **TSF-nexutils**, member of the **tiny-frameworks** family</sup>

---

***A lightweight JSON-RPC 2.0 over WebSocket framework for Cuis Smalltalk.***

`NexUtils-P2P` provides the building blocks for communicating Smalltalk nodes over WebSockets. A node can
act as both **client and server**, allowing bidirectional request/response communication between peers.

## Features

* JSON-RPC 2.0 requests, responses and notifications
* WebSocket transport 
* Bidirectional communication between nodes
* Synchronous request/response API
* Batch requests
* Request timeouts
* Session-based request tracking
* Delegate-based RPC dispatch
* Concurrent connections
* Lightweight P2P node abstraction

## Architecture


### NexRPCNode

`NexRPCNode` is the main P2P abstraction. A `NexRPCNode` can:

* start a WebSocket server
* connect to other nodes
* manage outgoing clients
* provide a common RPC delegate


### NexRPCSession

`NexRPCSession` represents one active connection. The session owns the state required for request/response handling, including:

* request IDs
* pending requests
* response synchronization
* request timeouts
* the underlying WebSocket

### NexRPCDispatcher

`NexRPCDispatcher` Maps incoming JSON-RPC requests to methods on the configured delegate.

For example:

```text
system.echo
  ↓
rpcSystemEcho:session:
```

The delegate therefore provides the application-specific RPC methods. (see also [why dotted-methods](dotted-methods.md))

---

## NexRPCDelegate

---

## Batch Requests

Multiple requests can be sent as a batch:

---

## Notifications

JSON-RPC notifications can be sent without waiting for a response.

---

## Status

NexUtils-P2P is currently under active development.
The API will still evolve.

---

## License

See the [cuis-smalltalk repository](README.md) for organizational information, licensing, contribution and security policies.

---


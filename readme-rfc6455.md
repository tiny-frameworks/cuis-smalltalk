
## WebSocket13 (RFC 6455) for Cuis Smalltalk

A lightweight, RFC 6455-compliant WebSocket (Version 13) client and server implementation for Cuis Smalltalk (`WebClient`), modernized from the legacy `WebSocket07` baseline.

## Key Features

* **Full RFC 6455 Opening Handshake (Client & Server):**
  * Server-side HTTP `101 Switching Protocols` upgrade (`WebRequest >> #asWebSocket13`), enforcing `GET`, `HTTP/1.1`, `Upgrade: websocket`, `Connection: Upgrade`, `Sec-WebSocket-Version: 13`, and valid 16-byte Base64 nonces (returning `426 Upgrade Required` for unsupported versions).
  * Client-side `ws://` and `wss://` support (`WebClient class >> #webSocketTo:`), validating `101`, `Upgrade`, `Connection`, and the SHA-1 `Sec-WebSocket-Accept` digest.
* **Complete Data Framing & Fragmentation:**
  * Supports unfragmented and fragmented text (`0x1`), binary (`0x2`), and continuation (`0x0`) frames across 7-bit, 16-bit, and 64-bit payload lengths.
  * Rejects non-minimal payload length encodings, non-zero `RSV` bits, and fragmented or oversized (`> 125` bytes) control frames with Close Code `1002`.
  * Handles interleaved control frames (`Ping`, `Pong`, `Close`) inside active fragmented message sequences.
* **Security & Stability:**
  * Enforces mandatory client-to-server masking (`1002` on unmasked client frames) and unmasked server-to-client frames.
  * Configurable `maxMessageSize` limit (default: 16 MiB) using a linear `WriteStream` assembly buffer, rejecting oversized payloads with Close Code `1009`.
  * Strict UTF-8 validation (including overlong encoding and surrogate checks) for text frames and close reasons (`1007` on invalid UTF-8).
  * Thread-safe frame transmission protected by `writeMutex` (`Semaphore forMutualExclusion`).
* **Graceful Closing Handshake:**
  * Echoes valid peer close status codes (`1000`, `1001`, etc.), rejects reserved wire codes (`1004`, `1005`, `1006`, `1015`), and emits `1002`/`1007` close frames prior to raising protocol exceptions.

---

## TLS / WSS Termination (Reverse Proxy)

`WebSocket13` is intentionally kept as a pure Smalltalk implementation focusing on plain `ws://` over internal or trusted networks, without relying on legacy native VM SSL plugins. For public-facing deployments requiring encrypted `wss://` connections, delegate TLS termination and certificate management to an external reverse proxy such as [Caddy](https://caddyserver.com/).

Caddy handles HTTP/1.1 `Upgrade` headers and WebSocket proxying automatically out of the box:

```caddyfile
ws.example.com {
    reverse_proxy 127.0.0.1:8080
}
```
---

## Architecture Overview

```text
+---------------------------------------------------------------+
|                        Application Layer                      |
|         onMessage: / onPing: / onPong: / onClose: / send:     |
+-------------------------------+-------------------------------+
                                |
+-------------------------------v-------------------------------+
|                          WebSocket13                          |
|  - Frame Parser & Assembler (readFrameFrom: / WriteStream)    |
|  - Thread-Safe Writer (writeMutex + 4x XOR Masking)           |
|  - Control & Close State Machine (1000 / 1002 / 1007 / 1009)  |
+---------------+-------------------------------+---------------+
                |                               |
+---------------v---------------+ +-------------v---------------+
|      Server Upgrade Path      | |      Client Connect Path    |
|  WebRequest >> #asWebSocket13 | | WebClient >> #webSocket13:  |
+---------------+---------------+ +-------------+---------------+
                |                               |
                +---------------+---------------+
                                |
                +---------------v---------------+
                |    SocketStream / TLS Stream   |
                +-------------------------------+

```

---

## Compliance Matrix

***List of the complete compliance matrix for the current `WebSocket13` implementation in Cuis Smalltalk, compared directly against the chapters of RFC 6455***:

| RFC 6455 Section | Requirement | Status | Implementation in `WebSocket13` / `WebClient` |
| --- | --- | --- | --- |
| **Sec. 3** (URIs) | `ws://` & `wss://` Schemata, Default-Ports (`80`/`443`), no Fragment-Identifier (`#`) | ✅ | `WebClient >> #initializeFromUrl:` mapps `ws` → `http` and `wss` → `https`. TLS/`wss://` is deliberately delegated to Caddy for production. |
| **Sec. 4.1** (Client Handshake) | `GET`, `HTTP/1.1`, `Upgrade: websocket`, `Connection: Upgrade`, 16-Byte Base64 `Sec-WebSocket-Key`, `Sec-WebSocket-Version: 13`, `Sec-WebSocket-Accept` SHA-1 check | ✅ | `WebClient class >> #webSocket13:protocol:` & `WebUtils class >> #webSocketHash13:` / `#randomBytes:`. |
| **Sec. 4.2 / 4.4** (Server Handshake) | Validation from `GET`, `HTTP/1.1`, `Upgrade`, `Connection`, 16-Byte `Sec-WebSocket-Key`, Version `13`, `101 Switching Protocols` or `426 Upgrade Required` + `Sec-WebSocket-Version: 13` | ✅ | `WebRequest >> #asWebSocket13` & `WebRequest >> #send426Response` (iincl. backward compatibility for version `'7'`/`'07'`). |
| **Sec. 5.2** (Base Framing) | `FIN`, `RSV1-3 = 0`, 4-Bit-Opcode (`0x0`, `0x1`, `0x2`, `0x8`, `0x9`, `0xA`), `MASK`-Bit, 7-Bit / 16-Bit / 64-Bit Payload-length (minimal encoding) | ✅ | `readFrameFrom:` & `send:code:final:mask:`. non-minimal length, `RSV != 0` and reserved Opcodes trigger close `1002`. |
| **Sec. 5.3** (Client-to-Server Masking) | Mandatory masking from client to server (32-Bit CSPRNG-Key + XOR), unmasked frames from server to client | ✅ | `WebUtils randomBytes: 4` + 4x-Loop-Unrolled In-Place-XOR (`xor:with:`); unmasked client-frames end with `1002`. |
| **Sec. 5.4** (Fragmentation) | `FIN=0` Startframe (`0x1`/`0x2`), `FIN=0` Continuation (`0x0`), `FIN=1` Diploma (`0x0`), interleaved Control Frames | ✅ | Linearer `WriteStream`-Assembly-Buffer (`frameData`), `firstFragment:` / `nextFragment:` / `lastFragment:`. |
| **Sec. 5.5** (Control Frames) | `Close` (`0x8`), `Ping` (`0x9`), `Pong` (`0xA`) must not be fragmented (`FIN=1`) and may be at most `125` bytes in size | ✅ | Violations are intercepted before the payload is read and terminated with `1002`; `Ping` is automatically answered with `Pong`. |
| **Sec. 5.6** (Data Frames) | Text (`0x1`) as valid UTF-8, Binary (`0x2`) als `ByteArray` | ✅ | Strikt UTF-8-Validation (incl. Overlong- & Surrogate-Check), `1007` for invalid UTF-8. |
| **Sec. 7** (Closing Handshake) | Statuscodes (`1000`–`4999`), Rejection of reserved Wire-Codes (`1004`, `1005`, `1006`, `1015`), Code-Echo & Reason-UTF-8-Check | ✅ | `closeWithCode:reason:` & `handleCloseFrame:`, plus `1002`/`1007` Close-Frames before Protocoll-Exceptions. |
| **Sec. 8.1** (Error Handling) | clean closing (`1002` Protocol Error, `1007` Invalid Payload, `1009` Message Too Big) insted silent abort | ✅ | Configurable `maxMessageSize` (Default 16 MiB → `1009`), `readExactly:from:` for precise EOF detection. |
| **Sec. 9** (Extensions & Subprotocols) | `Sec-WebSocket-Extensions` (`RSV` bits) & `Sec-WebSocket-Protocol` | ➖ | Deliberately out of scope (`RSV1-3` must be `0`; Client-Header-Forwarding available, Leave server negotiation to the application). |
| **Sec. 10** (Security & Concurrency) | Protection against memory exhaustion (`maxMessageSize`), strong Entropie, Thread-Safety | ✅ | `maxMessageSize`, `WebUtils randomBytes:` (`/dev/urandom` + SHA-256-Fallback via `digitAt:`), `writeMutex` (`Semaphore forMutualExclusion`). |

---

### Summary of key technical specifications

* **Dependencies:** 100 % pure Cuis Smalltalk (`WebClient-Core`, no external packages or native VM plugins required).
* **Test coverage:** Complete SUnit-Suite (`WebSocket13Test` & `WebSocket13IntegrationTest`) inclusive RFC-5.7-Testvektors, Fragmentation, UTF-8-borderline cases, Concurrency (`writeMutex`) and `WebUtils randomBytes:`.

---

### What is intentionally omitted or optional (for later development stages)

These points are defined in RFC 6455, but for a lean, reliable core (e.g., for JSON-RPC 2.0), they are either optional or intentionally excluded:

* **Subprotocol negotiation (Sec-WebSocket-Protocol):**
    - **Current status**: The client may optionally send a `Sec-WebSocket-Protocol` header, but the server (`asWebSocket13`) does not validate the requested subprotocol and does not return a corresponding `Sec-WebSocket-Protocol` response header.
    - **When necessary**: Only if you wish to multiplex different protocols over the same endpoint.

* **Extensions (Sec-WebSocket-Extensions, e.g., permessage-deflate / RFC 7692):**
    - **Current state**: RSV1–RSV3 are strictly checked to ensure they are 0 (error 1002); compression is not active.
    - **When necessary**: Only when large JSON or text payloads need to be compressed for transmission over slow connections..

* **Incremental UTF-8 validation per fragment:**
    - **Current state**: `readFrameFrom:` performs a one-time UTF-8 check once the complete, assembled message (where `final = true`) is available.
    - **RFC detail**: Rigorous test suites verify "fail-fast UTF-8" behavior—that is, whether an invalid UTF-8 byte triggers an immediate termination (error code 1007) upon appearing in the very first fragment, rather than waiting until all subsequent fragments have been transmitted. In practice, performing the check at the end of the message yields the same outcome, as invalid UTF-8 is never permitted to reach the `onMessage:` handler.

---

## Usage Examples

### Client Connection

```smalltalk
| ws |
ws := WebClient webSocketTo: 'ws://localhost:8080/echo'.
ws onMessage: [ :data :type :socket |
    Transcript show: 'Received: ', data printString; cr ].
ws onClose: [ :socket |
    Transcript show: 'Connection closed'; cr ].
ws onError: [ :ex :socket |
    Transcript show: 'Error: ', ex description; cr ].

ws fork.
ws send: 'Hello RFC 6455!'.
ws send: #[1 2 3 4].
ws close.

```

### Server Endpoint

```smalltalk
| server |
server := WebServer new listenOn: 8080.
server addService: '/echo' action: [ :req |
    | ws |
    ws := req asWebSocket.
    ws ifNotNil: [
        ws maxMessageSize: 4 * 1024 * 1024. "4 MiB limit"
        ws onMessage: [ :data :type :socket |
            ws send: data ].
        ws run ] ].

```

### Fragmented Sending

```smalltalk
ws firstFragment: 'Part 1 - '.
ws nextFragment: 'Part 2 - '.
ws lastFragment: 'Part 3'.

```

---

## Testing

The package includes comprehensive SUnit test suites covering RFC 6455 Section 5.7 test vectors, masking, fragmentation, UTF-8 edge cases, EOF handling, concurrency, and localhost `WebClient` ↔ `WebServer` integration:

* `WebSocket13Test` – Unit tests for framing, masking, close codes, `maxMessageSize`, UTF-8 validation, and concurrent sends.
* `WebSocket13IntegrationTest` – End-to-end TCP tests over `localhost`.

Run the test suite in Cuis via the **SUnit Test Runner** (`TestRunner open`).

---

## Intentional Scope Boundaries

* **Extensions (`Sec-WebSocket-Extensions`):** Not negotiated (`RSV1`–`RSV3` must be `0`).
* **Subprotocol Negotiation (`Sec-WebSocket-Protocol`):** Client header forwarding is supported; server-side subprotocol selection is left to higher-level application protocols.



## License

See the [cuis-smalltalk repository](README.md) for organizational information, licensing, contribution and security policies.

---

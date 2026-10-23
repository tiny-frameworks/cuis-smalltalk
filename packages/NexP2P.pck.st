'From Cuis7.9 [latest update: #8266] on 22 October 2026 at 7:55:51 pm'!
'Description '!
!provides: 'NexP2P' 1 24!
!requires: 'Cuis-Base' 79 8266 nil!
!requires: 'WebClient' 1 39 nil!
!requires: 'JSON' 1 29 nil!
!requires: 'NexCryto' 1 2 nil!
SystemOrganization addCategory: #NexP2P!
SystemOrganization addCategory: #'NexP2P-Delegate'!
SystemOrganization addCategory: #'NexP2P-Core'!
SystemOrganization addCategory: #'NexP2P-Session'!


!classDefinition: #NexP2PClient category: #'NexP2P-Core'!
Object subclass: #NexP2PClient
	instanceVariableNames: 'socket listenerProcess state pendingCalls nextRequestId dispatcher session'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Core'!
!classDefinition: 'NexP2PClient class' category: #'NexP2P-Core'!
NexP2PClient class
	instanceVariableNames: ''!

!classDefinition: #NexP2PConstants category: #'NexP2P-Core'!
Object subclass: #NexP2PConstants
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Core'!
!classDefinition: 'NexP2PConstants class' category: #'NexP2P-Core'!
NexP2PConstants class
	instanceVariableNames: ''!

!classDefinition: #NexP2PDispatcher category: #'NexP2P-Core'!
Object subclass: #NexP2PDispatcher
	instanceVariableNames: 'delegate'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Core'!
!classDefinition: 'NexP2PDispatcher class' category: #'NexP2P-Core'!
NexP2PDispatcher class
	instanceVariableNames: ''!

!classDefinition: #NexP2PNode category: #'NexP2P-Core'!
Object subclass: #NexP2PNode
	instanceVariableNames: 'delegate dispatcher state server'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Core'!
!classDefinition: 'NexP2PNode class' category: #'NexP2P-Core'!
NexP2PNode class
	instanceVariableNames: ''!

!classDefinition: #NexP2PProtocol category: #'NexP2P-Core'!
Object subclass: #NexP2PProtocol
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Core'!
!classDefinition: 'NexP2PProtocol class' category: #'NexP2P-Core'!
NexP2PProtocol class
	instanceVariableNames: ''!

!classDefinition: #NexP2PBaseDelegate category: #'NexP2P-Delegate'!
Object subclass: #NexP2PBaseDelegate
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Delegate'!
!classDefinition: 'NexP2PBaseDelegate class' category: #'NexP2P-Delegate'!
NexP2PBaseDelegate class
	instanceVariableNames: ''!

!classDefinition: #NexP2PSession category: #'NexP2P-Session'!
Object subclass: #NexP2PSession
	instanceVariableNames: 'socket state pendingCalls nextRequestId listenerProcess dispatcher'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Session'!
!classDefinition: 'NexP2PSession class' category: #'NexP2P-Session'!
NexP2PSession class
	instanceVariableNames: ''!


!NexP2PDispatcher commentStamp: '<historical>' prior: 0!
NexP2PBaseDelegate is the default delegate for a NexP2PNode.

It provides the standard RPC methods shared by every node, including
system.ping, system.echo, and an authentication extension point.

Application delegates subclass NexP2PBaseDelegate to add application-
specific RPC methods.!

!NexP2PBaseDelegate commentStamp: '<historical>' prior: 0!
NexP2PBaseDelegate is the default delegate for a NexP2PNode.

It provides the standard RPC methods shared by every node, including
system.ping, system.echo, and an authentication extension point.

Application delegates subclass NexP2PBaseDelegate to add application-
specific RPC methods.!

!NexP2PClient methodsFor: 'initialization' stamp: 'schorsch 21/Oct/2026, 8:39:59 pm (UTC)'!
initialize

	super initialize.

	socket := nil.
	listenerProcess := nil.
	pendingCalls := Dictionary new.
	nextRequestId := 0.
	
	state := #stopped
	
! !

!NexP2PClient methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 4:14:37 pm (UTC)'!
dispatcher
	"Answer the value of dispatcher"

	^ dispatcher! !

!NexP2PClient methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 4:15:05 pm (UTC)'!
dispatcher: aDispatcher
	"Set the value of dispatcher"

	dispatcher :=aDispatcher! !

!NexP2PClient methodsFor: 'accessing' stamp: 'schorsch 21/Oct/2026, 8:09:20 am (UTC)'!
listenerProcess
	"Answer the value of listenerProcess"

	^ listenerProcess! !

!NexP2PClient methodsFor: 'accessing' stamp: 'schorsch 21/Oct/2026, 8:09:20 am (UTC)'!
listenerProcess: anObject
	"Set the value of listenerProcess"

	listenerProcess := anObject! !

!NexP2PClient methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 4:14:37 pm (UTC)'!
nextRequestId: anObject
	"Set the value of nextRequestId"

	nextRequestId := anObject! !

!NexP2PClient methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 4:14:37 pm (UTC)'!
pendingCalls
	"Answer the value of pendingCalls"

	^ pendingCalls! !

!NexP2PClient methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 4:14:37 pm (UTC)'!
pendingCalls: anObject
	"Set the value of pendingCalls"

	pendingCalls := anObject! !

!NexP2PClient methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 4:14:37 pm (UTC)'!
session
	"Answer the value of session"

	^ session! !

!NexP2PClient methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 4:15:27 pm (UTC)'!
session: aSession
	"Set the value of session"

	session := aSession! !

!NexP2PClient methodsFor: 'accessing' stamp: 'schorsch 21/Oct/2026, 8:09:20 am (UTC)'!
socket
	"Answer the value of socket"

	^ socket! !

!NexP2PClient methodsFor: 'accessing' stamp: 'schorsch 21/Oct/2026, 8:09:20 am (UTC)'!
socket: anObject
	"Set the value of socket"

	socket := anObject! !

!NexP2PClient methodsFor: 'accessing' stamp: 'schorsch 21/Oct/2026, 8:09:20 am (UTC)'!
state
	"Answer the value of state"

	^ state! !

!NexP2PClient methodsFor: 'accessing' stamp: 'schorsch 21/Oct/2026, 8:09:20 am (UTC)'!
state: anObject
	"Set the value of state"

	state := anObject! !

!NexP2PClient methodsFor: 'lifecycle' stamp: 'schorsch 22/Oct/2026, 5:42:57 pm (UTC)'!
connectTo: aHost port: aPort path: aPath
	| stream key request status headers accept |

	socket ifNotNil: [ ^ self ].

	stream := SocketStream
		openConnectionToHostNamed: aHost
		port: aPort.
	stream timeout: 300.
	key := NexCSPRNG generateWebSocketKey.
	
	request :=
		'GET ', aPath, ' HTTP/1.1', String crlfString,
		'Host: ', aHost, ':', aPort printString, String crlfString,
		'Upgrade: websocket', String crlfString,
		'Connection: Upgrade', String crlfString,
		'Sec-WebSocket-Key: ', key, String crlfString,
		'Sec-WebSocket-Version: 13', String crlfString,
		String crlfString.

	stream nextPutAll: request.
	stream flush.

	status := stream upToAll: String crlfString.
	headers := WebUtils readHeadersFrom: stream.

	accept := (headers
		detect: [ :each | each key = 'sec-websocket-accept' ] ifNone: [ nil ]) value.

	accept = (WebUtils webSocketHash07: key) ifFalse: [
		stream close.
		self error: 'WebSocket-Handshake fehlgeschlagen'
	].

	socket := WebSocket07 on: stream.

	session := NexP2PSession
		on: socket
		dispatcher: dispatcher.
	session start.
	
	state := #running.

	^ self
! !

!NexP2PClient methodsFor: 'lifecycle' stamp: 'schorsch 22/Oct/2026, 6:39:30 am (UTC)'!
failPendingCalls: anError
	| calls |

	calls := pendingCalls values asArray.
	pendingCalls removeAll.
	calls do: [ :call |
		call at: 'onError' ifPresent: [ :block |
			[ block value: anError ]
                    on: Error do: [ :exception | ]
		]
	].
	^ self.
! !

!NexP2PClient methodsFor: 'lifecycle' stamp: 'schorsch 22/Oct/2026, 6:43:38 am (UTC)'!
listen

	socket ifNil: [ ^ self ].
	[
		socket run
	] ensure: [
		self failPendingCalls: 'Verbindung beendet'.
		socket ifNotNil: [
			[ socket close ] on: Error do: [ :ex | ].
			socket := nil.
		].
		state := #stopped.
		listenerProcess := nil.
	]
! !

!NexP2PClient methodsFor: 'lifecycle' stamp: 'schorsch 21/Oct/2026, 8:42:41 pm (UTC)'!
registerCall: anId onResult: resultBlock onError: errorBlock
	| call |
	
	call := Dictionary new.
	call at: 'onResult' put: resultBlock.
	call at: 'onError' put: errorBlock.
	pendingCalls at: anId put: call.

	^ self
! !

!NexP2PClient methodsFor: 'lifecycle' stamp: 'schorsch 21/Oct/2026, 12:24:09 pm (UTC)'!
send: aMessage

	socket ifNil: [
		self error: 'Keine WebSocket-Verbindung'
	].

	socket send: aMessage
	
! !

!NexP2PClient methodsFor: 'lifecycle' stamp: 'schorsch 21/Oct/2026, 12:18:28 pm (UTC)'!
startListening

	listenerProcess ifNotNil: [ ^ self ].
	listenerProcess := [
		self listen
	] forkAt: Processor userBackgroundPriority.

	^ self
! !

!NexP2PClient methodsFor: 'lifecycle' stamp: 'schorsch 21/Oct/2026, 12:31:43 pm (UTC)'!
stop

	listenerProcess ifNotNil: [
		listenerProcess terminate.
		listenerProcess := nil.
	].

	socket ifNotNil: [
		socket close.
		socket := nil.
	].

	state := #stopped.
	^ self.
! !

!NexP2PClient methodsFor: 'handshake' stamp: 'schorsch 21/Oct/2026, 5:03:22 pm (UTC)'!
generateEntropyBytes: aCount
	"Erzeugt aCount Zufallsbytes aus Cuis-System-Entropie via SHA-256"
	| seed PRNG hasher hashInteger resultBytes |
	
	"1. Pseudo-Random als zusätzlichen Entropie-Mixer initialisieren"
	PRNG := Random new.
	
	"2. Entropie-String aus Cuis-Systemzuständen bauen"
	seed := String streamContents: [ :strm |
		strm 
			nextPutAll: Time millisecondClockValue printString;
			nextPutAll: Time localMicrosecondClock printString;
			nextPutAll: Smalltalk lowSpaceWatcherProcess printString;
			nextPutAll: Sensor mousePoint printString;
			nextPutAll: PRNG next printString;
			nextPutAll: Smalltalk garbageCollectMost printString ].

	"3. SHA-256 Hash berechnen"
	hasher := SecureHashAlgorithm256 new.
	hashInteger := hasher hashMessage: seed asByteArray.

	"4. LargePositiveInteger (32 Bytes / 256 Bit) in ByteArray umwandeln"
	resultBytes := ByteArray new: 32.
	1 to: 32 do: [ :i |
		resultBytes at: (33 - i) put: (hashInteger digitAt: i) ].

	"5. Genau aCount Bytes zurückgeben"
	^ resultBytes copyFrom: 1 to: (aCount min: resultBytes size)
	! !

!NexP2PClient methodsFor: 'handshake' stamp: 'schorsch 21/Oct/2026, 4:33:04 pm (UTC)'!
generateWebSocketKey

	"Erzeugt 16 Zufallsbytes und liefert deren Base64-Repräsentation"
	^ (self nextBytes: 16) base64Encoded! !

!NexP2PClient methodsFor: 'handshake' stamp: 'schorsch 21/Oct/2026, 4:34:51 pm (UTC)'!
nextBytes: aCount
	"Liefert aCount kryptografisch sichere Zufallsbytes"

	"1. POSIX (/dev/urandom)"
	('/dev/urandom' asFileEntry exists) ifTrue: [
		^ '/dev/urandom' asFileEntry readStreamDo: [ :stream |
			stream binary.
			stream next: aCount ] ].

	"2. Cross-Platform Standalone Fallback"
	^ self generateEntropyBytes: aCount! !

!NexP2PClient methodsFor: 'rpc calls' stamp: 'schorsch 22/Oct/2026, 4:38:57 pm (UTC)'!
call: aMethod params: params onResult: resultBlock onError: errorBlock

	state = #running ifFalse: [
		self error: 'Keine aktive Verbindung'
	].

	session ifNil: [
		self error: 'Keine aktive Session'
	].

	^ session
		call: aMethod
		params: params
		onResult: resultBlock
		onError: errorBlock.
! !

!NexP2PClient methodsFor: 'rpc calls' stamp: 'schorsch 21/Oct/2026, 8:47:46 pm (UTC)'!
handleResponse: aMessage
	| anId call |

	anId := aMessage at: 'id' ifAbsent: [ ^ self ].
	call := pendingCalls at: anId ifAbsent: [ ^ self ].
	
	pendingCalls removeKey: anId.

	(aMessage includesKey: 'error') ifTrue: [
		call at: 'onError' ifPresent: [ :block | 
			block value: (aMessage at: 'error') 
		]
	] ifFalse: [
		call at: 'onResult' ifPresent: [ :block | 
			block value: (aMessage at: 'result') 
		]
	].

	^ self.
! !

!NexP2PClient methodsFor: 'rpc calls' stamp: 'schorsch 21/Oct/2026, 8:41:40 pm (UTC)'!
nextRequestId

	nextRequestId := nextRequestId + 1.
	^ nextRequestId.
! !

!NexP2PClient class methodsFor: 'as yet unclassified' stamp: 'schorsch 21/Oct/2026, 2:32:26 pm (UTC)'!
webSocketKey

    ^ 'dGhlIHNhbXBsZSBub25jZQ=='
! !

!NexP2PConstants class methodsFor: 'JSON-RPC error codes' stamp: 'sch 19/Oct/2026, 2:47:19 pm (UTC)'!
internalError

	^ -32603! !

!NexP2PConstants class methodsFor: 'JSON-RPC error codes' stamp: 'sch 19/Oct/2026, 2:47:01 pm (UTC)'!
invalidParams

	^ -32602! !

!NexP2PConstants class methodsFor: 'JSON-RPC error codes' stamp: 'sch 19/Oct/2026, 2:46:17 pm (UTC)'!
invalidRequest

	^ -32600! !

!NexP2PConstants class methodsFor: 'JSON-RPC error codes' stamp: 'sch 19/Oct/2026, 2:46:41 pm (UTC)'!
methodNotFound

	^ -32601! !

!NexP2PConstants class methodsFor: 'JSON-RPC error codes' stamp: 'sch 19/Oct/2026, 2:46:01 pm (UTC)'!
parseError

	^ -32700! !

!NexP2PDispatcher methodsFor: 'initialization' stamp: 'sch 19/Oct/2026, 11:19:38 am (UTC)'!
initialize

	super initialize.
	
	delegate := NexP2PBaseDelegate new! !

!NexP2PDispatcher methodsFor: 'accessing' stamp: 'sch 19/Oct/2026, 11:20:01 am (UTC)'!
delegate
	"Answer the value of delegate"

	^ delegate! !

!NexP2PDispatcher methodsFor: 'accessing' stamp: 'sch 19/Oct/2026, 11:20:01 am (UTC)'!
delegate: anObject
	"Set the value of delegate"

	delegate := anObject! !

!NexP2PDispatcher methodsFor: 'validation' stamp: 'sch 19/Oct/2026, 11:25:39 am (UTC)'!
handlesMethod: aMethod

	^ delegate handlesMethod: aMethod! !

!NexP2PDispatcher methodsFor: 'dispatching' stamp: 'sch 19/Oct/2026, 3:18:59 pm (UTC)'!
dispatch: aMethod with: params
	| selector |

	(delegate handlesMethod: aMethod) ifFalse: [
		self error: 'Unsupported method: ', aMethod
	].

	selector := self selectorForMethod: aMethod.
	selector ifNil: [
		self error: 'Unsupported delegate method: ', aMethod
	].

	selector numArgs = 0 ifTrue: [
		^ delegate perform: selector
	].

	selector numArgs = 1 ifTrue: [
		^ delegate perform: selector with: params
	].

	self error: 'Unsupported selector: ', selector printString
	
	! !

!NexP2PDispatcher methodsFor: 'dispatching' stamp: 'sch 19/Oct/2026, 3:38:17 pm (UTC)'!
dispatchRequest: aRequest
	| method params requestId result protocol |

	protocol := NexP2PProtocol new.

	(protocol isValidRequest: aRequest) ifFalse: [
		^ protocol
			responseWithError: NexP2PConstants invalidRequest
			message: 'Invalid Request'
			id: nil
	].

	method := aRequest at: 'method'.
	params := aRequest at: 'params' ifAbsent: [ nil ].
	requestId := aRequest at: 'id' ifAbsent: [ nil ].

	(self handlesMethod: method) ifFalse: [
		(protocol isNotification: aRequest) ifTrue: [ ^ nil ].
		^ protocol
			responseWithError: NexP2PConstants methodNotFound
			message: 'Method not found'
			id: requestId
	].

	[
		result := self
			dispatch: method
			with: params
	] on: Error do: [ :exception |
		(protocol isNotification: aRequest) ifTrue: [ ^ nil ].

		^ protocol
			responseWithError: NexP2PConstants internalError
			message: 'Internal error'
			id: requestId
	].

	(protocol isNotification: aRequest) ifTrue: [ ^ nil ].

	^ protocol responseWithResult: result id: requestId
! !

!NexP2PDispatcher methodsFor: 'dispatching' stamp: 'sch 19/Oct/2026, 3:08:24 pm (UTC)'!
selectorForMethod: aMethod

	aMethod = 'system.ping' ifTrue: [ ^ #ping	].
	aMethod = 'system.echo' ifTrue: [ ^ #echo: ].

	^ nil! !

!NexP2PNode methodsFor: 'initialization' stamp: 'schorsch 20/Oct/2026, 12:20:06 pm (UTC)'!
initialize

	super initialize.

	delegate := self class defaultDelegate.
	dispatcher := NexP2PDispatcher new.
	dispatcher delegate: delegate.
	state := self class defaultState.
	! !

!NexP2PNode methodsFor: 'lifecycle' stamp: 'schorsch 22/Oct/2026, 5:18:22 pm (UTC)'!
start

	state = #running ifTrue: [ ^ self ].

	server := WebServer new.
	server addService: '/p2p' action: [ :req |
		| ws |

		Transcript show: 'NexP2P: WebSocket-Anfrage'; cr.

		ws := req asWebSocket.
		ws timeout: 300.

		ws onMessage: [ :data |
			| protocol request response |

			Transcript
				show: 'NexP2P: Nachricht empfangen: ';
				show: data printString;
				cr.

			protocol := NexP2PProtocol new.

			[
			request := protocol decode: data.
			response := dispatcher dispatchRequest: request.

			response ifNotNil: [
				ws send: (protocol encode: response)
			].
			] on: Error do: [ :exception |
    Transcript
        show: 'NexP2P: WebSocket-Fehler: ';
        show: exception class name;
        show: ' - ';
        show: exception description;
        cr.
			].
		].
	
		ws onClose: [
			Transcript show: 'NexP2P: WebSocket geschlossen'; cr.
		].

		ws onError: [ :ex |
			Transcript
				show: 'NexP2P: WebSocket-Fehler: ';
				show: ex description;
				cr.
		].

		ws run.
	].

	[
 		server listenOn: self class defaultPort.
		state := #running
	] on: Error do: [ :exception |
		server ifNotNil: [ server destroy ].
		server := nil.
		state := #stopped.
		exception pass
	].

	^ self
	
! !

!NexP2PNode methodsFor: 'lifecycle' stamp: 'schorsch 20/Oct/2026, 1:56:17 pm (UTC)'!
stop

	server ifNotNil: [
		server destroy.
		server := nil
	].

	state := #stopped.

	^ self.! !

!NexP2PNode methodsFor: 'accessing' stamp: 'schorsch 20/Oct/2026, 12:04:00 pm (UTC)'!
delegate
	"Answer the value of delegate"

	^ delegate! !

!NexP2PNode methodsFor: 'accessing' stamp: 'schorsch 20/Oct/2026, 12:04:44 pm (UTC)'!
delegate: aDelegate
	"Set the value of delegate"

	delegate := aDelegate.
	dispatcher delegate: aDelegate! !

!NexP2PNode methodsFor: 'accessing' stamp: 'schorsch 20/Oct/2026, 12:04:00 pm (UTC)'!
dispatcher
	"Answer the value of dispatcher"

	^ dispatcher! !

!NexP2PNode methodsFor: 'accessing' stamp: 'schorsch 20/Oct/2026, 12:57:41 pm (UTC)'!
server

	^ server.
	! !

!NexP2PNode methodsFor: 'accessing' stamp: 'schorsch 20/Oct/2026, 12:20:28 pm (UTC)'!
state

	^ state.! !

!NexP2PNode class methodsFor: 'defaults' stamp: 'schorsch 20/Oct/2026, 12:15:54 pm (UTC)'!
defaultDelegate

	^ NexP2PBaseDelegate new! !

!NexP2PNode class methodsFor: 'defaults' stamp: 'schorsch 20/Oct/2026, 12:57:15 pm (UTC)'!
defaultPort

	^ 40400! !

!NexP2PNode class methodsFor: 'defaults' stamp: 'schorsch 20/Oct/2026, 12:19:33 pm (UTC)'!
defaultState

	^ #stopped.! !

!NexP2PProtocol methodsFor: 'encoding/decoding' stamp: 'sch 19/Oct/2026, 11:48:32 am (UTC)'!
decode: aString

	^ Json readFrom: aString readStream.
! !

!NexP2PProtocol methodsFor: 'encoding/decoding' stamp: 'sch 19/Oct/2026, 11:39:06 am (UTC)'!
encode: aMessage

	^ Json render: aMessage! !

!NexP2PProtocol methodsFor: 'request creation' stamp: 'sch 19/Oct/2026, 11:36:17 am (UTC)'!
requestWithMethod: aMethod params: params id: anId
	| request |

	request := Dictionary new.
	request at: 'jsonrpc' put: '2.0'.
	request at: 'method' put: aMethod.
	anId ifNotNil: [
		request at: 'id' put: anId
	].
	params ifNotNil: [
		request at: 'params' put: params
	].
	^ request! !

!NexP2PProtocol methodsFor: 'validation' stamp: 'sch 19/Oct/2026, 2:05:32 pm (UTC)'!
isNotification: aMessage

	^ (aMessage includesKey: 'method') and: [ (aMessage includesKey: 'id') not ]! !

!NexP2PProtocol methodsFor: 'validation' stamp: 'sch 19/Oct/2026, 2:09:26 pm (UTC)'!
isValidRequest: aMessage
	"Answer whether aMessage is a valid JSON-RPC 2.0 request."

	(aMessage isKindOf: Dictionary) ifFalse: [
		^ false
	].

	(aMessage at: 'jsonrpc' ifAbsent: [ nil ]) = '2.0'
		ifFalse: [ ^ false ].
	(aMessage at: 'method' ifAbsent: [ nil ])
		isString ifFalse: [ ^ false ].
	(aMessage at: 'method') isEmpty ifTrue: [
		^ false
	].

	(aMessage includesKey: 'params') ifTrue: [ | params |
		params := aMessage at: 'params'.
		((params isKindOf: Dictionary) or: [ params isKindOf: Array ])
		ifFalse: [ ^ false ]
	].

	^ true
	! !

!NexP2PProtocol methodsFor: 'validation' stamp: 'sch 19/Oct/2026, 2:40:32 pm (UTC)'!
isValidResponse: aMessage
	| hasResult hasError errorObject |

	(aMessage respondsTo: #includesKey:)
		ifFalse: [ ^ false ].

	(aMessage at: 'jsonrpc' ifAbsent: [ nil ]) = '2.0'
		ifFalse: [ ^ false ].

	(aMessage includesKey: 'id')
		ifFalse: [ ^ false ].

	hasResult := aMessage includesKey: 'result'.
	hasError := aMessage includesKey: 'error'.

	hasResult = hasError ifTrue: [ ^ false ].

	hasError ifTrue: [
		errorObject := aMessage at: 'error'.
		(errorObject respondsTo: #at:ifAbsent:)
			ifFalse: [ ^ false ].
		((errorObject at: 'code' ifAbsent: [ nil ]) isNumber)
			ifFalse: [ ^ false ].
		((errorObject at: 'message' ifAbsent: [ nil ]) isString)
			ifFalse: [ ^ false ]
	].

	^ true
	! !

!NexP2PProtocol methodsFor: 'response creation' stamp: 'sch 19/Oct/2026, 2:35:48 pm (UTC)'!
responseWithError: aCode message: aMessage id: anId
	| errorObject response |

	errorObject := Dictionary new.
	errorObject at: 'code' put: aCode.
	errorObject at: 'message' put: aMessage.

	response := Dictionary new.
	response at: 'jsonrpc' put: '2.0'.
	response at: 'error' put: errorObject.
	response at: 'id' put: anId.
	
	^ response! !

!NexP2PProtocol methodsFor: 'response creation' stamp: 'sch 19/Oct/2026, 2:35:01 pm (UTC)'!
responseWithResult: aResult id: anId
	| response |

	response := Dictionary new.
	response at: 'jsonrpc' put: '2.0'.
	response at: 'result' put: aResult.
	response at: 'id' put: anId.
	
	^ response! !

!NexP2PBaseDelegate methodsFor: 'initialization' stamp: 'sch 19/Oct/2026, 7:09:35 am (UTC)'!
initialize

	super initialize! !

!NexP2PBaseDelegate methodsFor: 'validation' stamp: 'sch 19/Oct/2026, 7:13:15 am (UTC)'!
handlesMethod: aString

	^ #('system.ping' 'system.echo') includes: aString! !

!NexP2PBaseDelegate methodsFor: 'rpc methods' stamp: 'sch 19/Oct/2026, 7:12:54 am (UTC)'!
echo: anObject

	^ anObject! !

!NexP2PBaseDelegate methodsFor: 'rpc methods' stamp: 'schorsch 21/Oct/2026, 7:27:54 am (UTC)'!
ping

	^ DateAndTime now asString.! !

!NexP2PSession methodsFor: 'initialization' stamp: 'schorsch 22/Oct/2026, 3:50:21 pm (UTC)'!
initialize
	
	super initialize.
	
	state := #connected.
	pendingCalls := Dictionary new.
	nextRequestId := 0.! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 4:37:21 pm (UTC)'!
call: aMethod params: params onResult: resultBlock onError: errorBlock
	| requestId protocol request |

	requestId := self nextRequestId.

	self
		registerCall: requestId
		onResult: resultBlock
		onError: errorBlock.

	protocol := NexP2PProtocol new.
	request := protocol
		requestWithMethod: aMethod
		params: params
		id: requestId.

	self send: (protocol encode: request).
	^ requestId.
	
! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 3:44:27 pm (UTC)'!
dispatcher
	"Answer the value of dispatcher"

	^ dispatcher! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 3:44:27 pm (UTC)'!
dispatcher: anObject
	"Set the value of dispatcher"

	dispatcher := anObject! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 4:24:40 pm (UTC)'!
failPendingCalls: anError
	| calls |

	calls := pendingCalls values asArray.
	pendingCalls removeAll.

	calls do: [ :call |
		call at: #onError ifPresent: [ :block |
			[ block value: anError ]
		on: Error do: [ :exception | ]
		]
	].

	^ self.
	! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 4:00:53 pm (UTC)'!
handleMessage: aMessage
	| protocol message response |

	protocol := NexP2PProtocol new.
	message := protocol decode: aMessage.

	(message includesKey: 'method') ifTrue: [
		response := dispatcher dispatchRequest: message.
		response ifNotNil: [
			self send: (protocol encode: response)
		]
	] ifFalse: [
		self handleResponse: message
	].

! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 3:55:20 pm (UTC)'!
handleResponse: aResponse
	| id call |

	id := aResponse at: 'id' ifAbsent: [ ^ self ].
	call := pendingCalls at: id ifAbsent: [ ^ self ].
	pendingCalls removeKey: id.

	(aResponse includesKey: 'error') ifTrue: [
		(call at: #onError) value: (aResponse at: 'error')
	] ifFalse: [
		(call at: #onResult) value: (aResponse at: 'result')
	].
! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 5:35:34 pm (UTC)'!
listen

    socket ifNil: [ ^ self ].

    [
        [
	Transcript show: 'NexP2PSession: vor socket run'; cr.
socket run.
Transcript show: 'NexP2PSession: nach socket run'; cr.
            socket run
        ] on: Error do: [ :exception |
            Transcript
                show: 'NexP2PSession: socket run beendet: ';
                show: exception description;
                cr.
            exception pass
        ]
    ] ensure: [
        self failPendingCalls: 'Verbindung beendet'.

        socket ifNotNil: [
            [ socket close ] on: Error do: [ :ex | ].
            socket := nil.
        ].

        state := #closed.
        listenerProcess := nil.
    ]! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 3:44:27 pm (UTC)'!
listenerProcess
	"Answer the value of listenerProcess"

	^ listenerProcess! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 3:44:27 pm (UTC)'!
listenerProcess: anObject
	"Set the value of listenerProcess"

	listenerProcess := anObject! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 3:48:17 pm (UTC)'!
nextRequestId

	nextRequestId := nextRequestId + 1.
	^ nextRequestId.! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 3:44:27 pm (UTC)'!
nextRequestId: anObject
	"Set the value of nextRequestId"

	nextRequestId := anObject! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 3:44:27 pm (UTC)'!
pendingCalls
	"Answer the value of pendingCalls"

	^ pendingCalls! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 3:44:27 pm (UTC)'!
pendingCalls: anObject
	"Set the value of pendingCalls"

	pendingCalls := anObject! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 3:52:20 pm (UTC)'!
registerCall: anId onResult: resultBlock onError: errorBlock

	pendingCalls at: anId put: {
		#onResult -> resultBlock.
		#onError -> errorBlock
	} asDictionary.
	! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 3:58:27 pm (UTC)'!
send: aMessage

	socket ifNil: [
		self error: 'Keine WebSocket-Verbindung'
	].

	socket send: aMessage.
	! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 3:44:27 pm (UTC)'!
socket
	"Answer the value of socket"

	^ socket! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 3:44:27 pm (UTC)'!
socket: anObject
	"Set the value of socket"

	socket := anObject! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 4:32:10 pm (UTC)'!
start

	state = #closed ifTrue: [
		self error: 'Session ist geschlossen'
	].

	socket onMessage: [ :data |
		[
			self handleMessage: data
		] on: Error do: [ :exception |
			Transcript
  				show: 'NexP2PSession: Empfangsfehler: ';
				show: exception description;
				cr.
		].
	].

	listenerProcess := [
		self listen
	] forkAt: Processor userBackgroundPriority.

	^ self.
! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 3:44:27 pm (UTC)'!
state
	"Answer the value of state"

	^ state! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 3:44:27 pm (UTC)'!
state: anObject
	"Set the value of state"

	state := anObject! !

!NexP2PSession methodsFor: 'accessing' stamp: 'schorsch 22/Oct/2026, 4:29:31 pm (UTC)'!
stop

	state = #closed ifTrue: [ ^ self ].

	listenerProcess ifNotNil: [
		listenerProcess terminate.
		listenerProcess := nil.
	].

	socket ifNotNil: [
		[ socket close ] on: Error do: [ :exception | ].
		socket := nil.
	].

	self failPendingCalls: 'Verbindung beendet'.
	state := #closed.

	^ self.
	! !

!NexP2PSession class methodsFor: 'class initialization' stamp: 'schorsch 22/Oct/2026, 3:45:04 pm (UTC)'!
on: aWebSocket dispatcher: aDispatcher

	^ self new
		socket: aWebSocket;
		dispatcher: aDispatcher;
		yourself
		! !

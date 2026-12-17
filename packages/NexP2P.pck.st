'From Cuis7.9 [latest update: #8340] on 17 December 2026 at 7:12:44 pm'!
'Description '!
!provides: 'NexP2P' '1.7.1'!
!requires: 'WebClient' '2.0.0' '2.*.*'!
!requires: 'JSON' '1.29.0' '1.*.*'!
SystemOrganization addCategory: #NexP2P!
SystemOrganization addCategory: #'NexP2P-Core'!
SystemOrganization addCategory: #'NexP2P-Delegate'!
SystemOrganization addCategory: #'NexP2P-Cuis'!
SystemOrganization addCategory: #'NexP2P-Auth'!


!classDefinition: #NexBaseAuthenticator category: #'NexP2P-Auth'!
Object subclass: #NexBaseAuthenticator
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Auth'!
!classDefinition: 'NexBaseAuthenticator class' category: #'NexP2P-Auth'!
NexBaseAuthenticator class
	instanceVariableNames: ''!

!classDefinition: #NexTokenAuthenticator category: #'NexP2P-Auth'!
NexBaseAuthenticator subclass: #NexTokenAuthenticator
	instanceVariableNames: 'validTokens'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Auth'!
!classDefinition: 'NexTokenAuthenticator class' category: #'NexP2P-Auth'!
NexTokenAuthenticator class
	instanceVariableNames: ''!

!classDefinition: #NexCuisWebSocket category: #'NexP2P-Core'!
Object subclass: #NexCuisWebSocket
	instanceVariableNames: 'webSocket stream process state connectHandler messageHandler closeHandler errorHandler'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Core'!
!classDefinition: 'NexCuisWebSocket class' category: #'NexP2P-Core'!
NexCuisWebSocket class
	instanceVariableNames: ''!

!classDefinition: #NexDispatcher category: #'NexP2P-Core'!
Object subclass: #NexDispatcher
	instanceVariableNames: 'delegate'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Core'!
!classDefinition: 'NexDispatcher class' category: #'NexP2P-Core'!
NexDispatcher class
	instanceVariableNames: ''!

!classDefinition: #NexNode category: #'NexP2P-Core'!
Object subclass: #NexNode
	instanceVariableNames: 'peers delegate dispatcher server platform state nexPeerID'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Core'!
!classDefinition: 'NexNode class' category: #'NexP2P-Core'!
NexNode class
	instanceVariableNames: ''!

!classDefinition: #NexPeer category: #'NexP2P-Core'!
Object subclass: #NexPeer
	instanceVariableNames: 'id address port session'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Core'!
!classDefinition: 'NexPeer class' category: #'NexP2P-Core'!
NexPeer class
	instanceVariableNames: ''!

!classDefinition: #NexPlatform category: #'NexP2P-Core'!
Object subclass: #NexPlatform
	instanceVariableNames: ''
	classVariableNames: 'Current'
	poolDictionaries: ''
	category: 'NexP2P-Core'!
!classDefinition: 'NexPlatform class' category: #'NexP2P-Core'!
NexPlatform class
	instanceVariableNames: ''!

!classDefinition: #NexCuisPlatform category: #'NexP2P-Cuis'!
NexPlatform subclass: #NexCuisPlatform
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Cuis'!
!classDefinition: 'NexCuisPlatform class' category: #'NexP2P-Cuis'!
NexCuisPlatform class
	instanceVariableNames: ''!

!classDefinition: #NexProtocol category: #'NexP2P-Core'!
Object subclass: #NexProtocol
	instanceVariableNames: 'platform'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Core'!
!classDefinition: 'NexProtocol class' category: #'NexP2P-Core'!
NexProtocol class
	instanceVariableNames: ''!

!classDefinition: #NexSession category: #'NexP2P-Core'!
Object subclass: #NexSession
	instanceVariableNames: 'peer webSocket platform state connectHandler authenticated messageHandler closeHandler errorHandler nextRequestId pendingRequests requestMutex'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Core'!
!classDefinition: 'NexSession class' category: #'NexP2P-Core'!
NexSession class
	instanceVariableNames: ''!

!classDefinition: #NexWebSocket category: #'NexP2P-Core'!
Object subclass: #NexWebSocket
	instanceVariableNames: 'webSocket platform process state connectHandler messageHandler closeHandler errorHandler'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Core'!
!classDefinition: 'NexWebSocket class' category: #'NexP2P-Core'!
NexWebSocket class
	instanceVariableNames: ''!

!classDefinition: #NexBaseDelegate category: #'NexP2P-Delegate'!
Object subclass: #NexBaseDelegate
	instanceVariableNames: 'authenticator'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Delegate'!
!classDefinition: 'NexBaseDelegate class' category: #'NexP2P-Delegate'!
NexBaseDelegate class
	instanceVariableNames: ''!


!NexBaseAuthenticator methodsFor: 'testing' stamp: 'schorsch 17/Dec/2026, 5:36:19 pm (UTC)'!
requiresAuthentication

	^ true! !

!NexBaseAuthenticator methodsFor: 'authentication' stamp: 'schorsch 17/Dec/2026, 5:36:49 pm (UTC)'!
authenticate: aParams forSession: aSession
	"Prüft Credentials in aParams (z. B. token, apiKey, user/password).
	Gibt ein Dictionary mit dem Auth-Ergebnis zurück, z. B.:
	{'authenticated' -> true. 'subject' -> 'node-a'}."

	self subclassResponsibility! !

!NexTokenAuthenticator methodsFor: 'accessing' stamp: 'schorsch 17/Dec/2026, 5:38:38 pm (UTC)'!
addToken: aString

	validTokens add: aString! !

!NexTokenAuthenticator methodsFor: 'initialization' stamp: 'schorsch 17/Dec/2026, 5:38:13 pm (UTC)'!
initialize

	super initialize.

	validTokens := Set new! !

!NexTokenAuthenticator methodsFor: 'authentication' stamp: 'schorsch 17/Dec/2026, 5:42:42 pm (UTC)'!
authenticate: aParams forSession: aSession
	| token isValid |

	token := (aParams isKindOf: Dictionary)
		ifTrue: [ aParams at: 'token' ifAbsent: [ nil ] ]
		ifFalse: [ nil ].

	isValid := token notNil and: [ validTokens includes: token ].
	isValid ifTrue: [
		aSession ifNotNil: [ aSession authenticated: true ]
	].

	^ Dictionary new
		at: 'authenticated' put: isValid;
		yourself! !

!NexCuisWebSocket methodsFor: 'initialization' stamp: 'schorsch 11/Nov/2026, 3:47:10 pm (UTC)'!
initialize

	super initialize.

	state := #disconnected! !

!NexCuisWebSocket methodsFor: 'accessing' stamp: 'schorsch 11/Nov/2026, 3:48:51 pm (UTC)'!
closeHandler
	"Answer the value of closeHandler"

	^ closeHandler! !

!NexCuisWebSocket methodsFor: 'accessing' stamp: 'schorsch 11/Nov/2026, 3:48:51 pm (UTC)'!
closeHandler: anObject
	"Set the value of closeHandler"

	closeHandler := anObject! !

!NexCuisWebSocket methodsFor: 'accessing' stamp: 'schorsch 11/Nov/2026, 3:48:51 pm (UTC)'!
connectHandler
	"Answer the value of connectHandler"

	^ connectHandler! !

!NexCuisWebSocket methodsFor: 'accessing' stamp: 'schorsch 11/Nov/2026, 3:48:51 pm (UTC)'!
connectHandler: anObject
	"Set the value of connectHandler"

	connectHandler := anObject! !

!NexCuisWebSocket methodsFor: 'accessing' stamp: 'schorsch 11/Nov/2026, 3:48:51 pm (UTC)'!
errorHandler
	"Answer the value of errorHandler"

	^ errorHandler! !

!NexCuisWebSocket methodsFor: 'accessing' stamp: 'schorsch 11/Nov/2026, 3:48:51 pm (UTC)'!
errorHandler: anObject
	"Set the value of errorHandler"

	errorHandler := anObject! !

!NexCuisWebSocket methodsFor: 'accessing' stamp: 'schorsch 11/Nov/2026, 3:48:51 pm (UTC)'!
messageHandler
	"Answer the value of messageHandler"

	^ messageHandler! !

!NexCuisWebSocket methodsFor: 'accessing' stamp: 'schorsch 11/Nov/2026, 3:48:51 pm (UTC)'!
messageHandler: anObject
	"Set the value of messageHandler"

	messageHandler := anObject! !

!NexCuisWebSocket methodsFor: 'accessing' stamp: 'schorsch 11/Nov/2026, 3:48:51 pm (UTC)'!
process
	"Answer the value of process"

	^ process! !

!NexCuisWebSocket methodsFor: 'accessing' stamp: 'schorsch 11/Nov/2026, 3:48:51 pm (UTC)'!
process: anObject
	"Set the value of process"

	process := anObject! !

!NexCuisWebSocket methodsFor: 'accessing' stamp: 'schorsch 11/Nov/2026, 3:48:51 pm (UTC)'!
state
	"Answer the value of state"

	^ state! !

!NexCuisWebSocket methodsFor: 'accessing' stamp: 'schorsch 11/Nov/2026, 3:48:51 pm (UTC)'!
state: anObject
	"Set the value of state"

	state := anObject! !

!NexCuisWebSocket methodsFor: 'accessing' stamp: 'schorsch 11/Nov/2026, 3:48:51 pm (UTC)'!
stream
	"Answer the value of stream"

	^ stream! !

!NexCuisWebSocket methodsFor: 'accessing' stamp: 'schorsch 11/Nov/2026, 3:48:51 pm (UTC)'!
stream: anObject
	"Set the value of stream"

	stream := anObject! !

!NexCuisWebSocket methodsFor: 'accessing' stamp: 'schorsch 11/Nov/2026, 3:48:51 pm (UTC)'!
webSocket
	"Answer the value of webSocket"

	^ webSocket! !

!NexCuisWebSocket methodsFor: 'accessing' stamp: 'schorsch 11/Nov/2026, 3:48:51 pm (UTC)'!
webSocket: anObject
	"Set the value of webSocket"

	webSocket := anObject! !

!NexCuisWebSocket methodsFor: 'lifecycle' stamp: 'schorsch 11/Nov/2026, 4:11:22 pm (UTC)'!
adopt: aWebSocket

	webSocket := aWebSocket.
	state := #connected.

	messageHandler ifNotNil: [
		webSocket onMessage: messageHandler
	].

	closeHandler ifNotNil: [
		webSocket onClose: closeHandler
	].

	errorHandler ifNotNil: [
		webSocket onError: errorHandler
	]
! !

!NexCuisWebSocket methodsFor: 'lifecycle' stamp: 'schorsch 12/Nov/2026, 4:31:12 pm (UTC)'!
close

	state = #connecting ifTrue: [
		process ifNotNil: [
			process == Processor activeProcess ifFalse: [
				process terminate
			]
		]
	].

	webSocket ifNotNil: [
		[ webSocket close ] on: Error do: [ :ex | ].
		webSocket := nil
	].
	stream ifNotNil: [
		[ stream close ] on: Error do: [ :ex | ].
		stream := nil
	].
	state := #disconnected
	! !

!NexCuisWebSocket methodsFor: 'lifecycle' stamp: 'schorsch 12/Nov/2026, 4:27:36 pm (UTC)'!
connectTo: aHost port: aPort path: aPath

	state = #connecting ifTrue: [ ^ self ].
	state = #connected ifTrue: [ ^ self ].

	state := #connecting.

	process := [
		[
			[
				self connectToSynchronously: aHost port: aPort path: aPath
			] on: Error do: [ :ex |
				self triggerError: ex
			]
		] ensure: [
			process := nil
		]
	] newProcess.

	process resume! !

!NexCuisWebSocket methodsFor: 'lifecycle' stamp: 'schorsch 16/Dec/2026, 5:02:31 pm (UTC)'!
connectToSynchronously: aHost port: aPort path: aPath
	| key |

	stream := SocketStream
		openConnectionToHostNamed: aHost
		port: aPort.

	stream timeout: 300.

	"key := NexCSPRNG generateWebSocketKey."
	key := NexCuisPlatform randomBytes: 16.

	(self
		performHandshakeOn: stream
		host: aHost
		port: aPort
		path: aPath
		key: key)
			ifFalse: [
				self error: 'WebSocket RFC 6455 handshake failed'
			].

	webSocket := WebSocket13 on: stream.
	webSocket masking: true.

	messageHandler ifNotNil: [
		webSocket onMessage: messageHandler
	].
	closeHandler ifNotNil: [
		webSocket onClose: closeHandler
	].
	errorHandler ifNotNil: [
		webSocket onError: errorHandler
	].

	self triggerConnect! !

!NexCuisWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 11/Nov/2026, 4:06:05 pm (UTC)'!
onClose: aBlock

	closeHandler := aBlock.
	webSocket ifNotNil: [
		webSocket onClose: aBlock
	]! !

!NexCuisWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 17/Nov/2026, 8:02:34 am (UTC)'!
onConnect: aBlock

	connectHandler := aBlock! !

!NexCuisWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 11/Nov/2026, 4:06:23 pm (UTC)'!
onError: aBlock

	errorHandler := aBlock.
	webSocket ifNotNil: [
		webSocket onError: aBlock
	]! !

!NexCuisWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 11/Nov/2026, 4:05:52 pm (UTC)'!
onMessage: aBlock

	messageHandler := aBlock.
	webSocket ifNotNil: [
		webSocket onMessage: aBlock
	]! !

!NexCuisWebSocket methodsFor: 'sending' stamp: 'schorsch 11/Nov/2026, 4:58:39 pm (UTC)'!
handshakeRequestFor: aHost port: aPort path: aPath key: aKey
	| crlf |
	
	crlf := String crlfString.

	^ String streamContents: [ :request |
		request
			nextPutAll: 'GET ', aPath, ' HTTP/1.1', crlf;
			nextPutAll: 'Host: ', aHost, ':', aPort printString, crlf;
			nextPutAll: 'Upgrade: websocket', crlf;
			nextPutAll: 'Connection: Upgrade', crlf;
			nextPutAll: 'Sec-WebSocket-Key: ', aKey, crlf;
			nextPutAll: 'Sec-WebSocket-Version: 13', crlf;
			nextPutAll: crlf
	]! !

!NexCuisWebSocket methodsFor: 'sending' stamp: 'schorsch 11/Nov/2026, 5:14:42 pm (UTC)'!
performHandshakeOn: aStream host: aHost port: aPort path: aPath key: aKey
	| request statusLine headers |

	request := self
		handshakeRequestFor: aHost
		port: aPort
		path: aPath
		key: aKey.

	aStream nextPutAll: request.
	aStream flush.

	statusLine := aStream upToAll: String crlfString.
	headers := WebUtils readHeadersFrom: aStream.

	^ self
		validateHandshakeStatus: statusLine
		headers: headers
		key: aKey! !

!NexCuisWebSocket methodsFor: 'sending' stamp: 'schorsch 11/Nov/2026, 3:52:07 pm (UTC)'!
send: aString

	webSocket send: aString! !

!NexCuisWebSocket methodsFor: 'sending' stamp: 'schorsch 11/Nov/2026, 4:36:04 pm (UTC)'!
triggerConnect

	state := #connected.

	connectHandler ifNotNil: [
		connectHandler value
	]! !

!NexCuisWebSocket methodsFor: 'sending' stamp: 'schorsch 12/Nov/2026, 3:45:35 pm (UTC)'!
triggerError: anError

	self close.
	errorHandler ifNotNil: [
		errorHandler value: anError
	]
! !

!NexCuisWebSocket methodsFor: 'sending' stamp: 'schorsch 11/Nov/2026, 5:05:07 pm (UTC)'!
validateHandshakeStatus: aStatusLine headers: aHeaders key: aKey
	| acceptHeader upgradeHeader connectionHeader expectedAccept |
	
	(aStatusLine beginsWith: 'HTTP/1.1 101 ')
		ifFalse: [ ^ false ].

	upgradeHeader := aHeaders
		detect: [ :each | each key asLowercase = 'upgrade' ]
		ifNone: [ ^ false ].

	upgradeHeader value asLowercase = 'websocket'
		ifFalse: [ ^ false ].

	connectionHeader := aHeaders
		detect: [ :each | each key asLowercase = 'connection' ]
		ifNone: [ ^ false ].

	(connectionHeader value asLowercase includesSubString: 'upgrade')
		ifFalse: [ ^ false ].
		
	acceptHeader := aHeaders
		detect: [ :each | each key asLowercase = 'sec-websocket-accept' ]
		ifNone: [ ^ false ].

	expectedAccept := WebUtils webSocketHash13: aKey.

	^ acceptHeader value = expectedAccept
	! !

!NexDispatcher methodsFor: 'dispatching' stamp: 'schorsch 17/Dec/2026, 6:07:18 pm (UTC)'!
dispatchRequest: aRequest

	^ self dispatchRequest: aRequest forSession: nil! !

!NexDispatcher methodsFor: 'dispatching' stamp: 'schorsch 17/Dec/2026, 6:06:49 pm (UTC)'!
dispatchRequest: aRequest forSession: aSession
	| method params hasId id result |

	method := aRequest at: 'method' ifAbsent: [ nil ].
	params := aRequest at: 'params' ifAbsent: [ nil ].
	hasId := aRequest includesKey: 'id'.
	id := hasId ifTrue: [ aRequest at: 'id' ] ifFalse: [ nil ].

	(delegate notNil and: [ delegate handlesMethod: method ]) ifFalse: [
		hasId ifFalse: [ ^ nil ].
		^ Dictionary new
			at: 'jsonrpc' put: '2.0';
			at: 'error' put: (Dictionary new
				at: 'code' put: -32601;
				at: 'message' put: 'Method not found';
				yourself);
			at: 'id' put: id;
			yourself
	].

	[
		result := delegate
			invokeMethod: method
			withParams: params
			forSession: aSession
	] on: Error do: [ :ex |
		hasId ifFalse: [ ^ nil ].
		^ Dictionary new
			at: 'jsonrpc' put: '2.0';
			at: 'error' put: (Dictionary new
				at: 'code' put: ((ex respondsTo: #code)
					ifTrue: [ ex code ]
					ifFalse: [ -32603 ]);
				at: 'message' put: (ex messageText ifNil: [ 'Internal error' ]);
				yourself);
			at: 'id' put: id;
			yourself
	].

	hasId ifFalse: [ ^ nil ].

	^ Dictionary new
		at: 'jsonrpc' put: '2.0';
		at: 'result' put: result;
		at: 'id' put: id;
		yourself! !

!NexDispatcher methodsFor: 'accessing' stamp: 'schorsch 6/Nov/2026, 3:24:28 pm (UTC)'!
delegate
	"Answer the value of delegate"

	^ delegate! !

!NexDispatcher methodsFor: 'accessing' stamp: 'schorsch 6/Nov/2026, 3:24:28 pm (UTC)'!
delegate: anObject
	"Set the value of delegate"

	delegate := anObject! !

!NexNode methodsFor: 'initialization' stamp: 'schorsch 17/Dec/2026, 9:04:44 am (UTC)'!
initialize
	
	super initialize.
	
	peers := Dictionary new.
	platform := NexPlatform current.
	
	delegate := self class defaultDelegate.
	dispatcher := self class defaultDispatcher.
	dispatcher delegate: delegate.
	
	nexPeerID := 0.
	state := #stopped! !

!NexNode methodsFor: 'private' stamp: 'schorsch 16/Dec/2026, 5:13:58 pm (UTC)'!
acceptWebSocket: aWebSocket
	| peer session |

	peer := NexPeer new.
	self addPeer: peer.

	session := NexSession new.
	self configureSession: session forPeer: peer.
	session adoptWebSocket: aWebSocket.
	session run! !

!NexNode methodsFor: 'private' stamp: 'schorsch 17/Dec/2026, 8:03:46 am (UTC)'!
configureSession: aSession forPeer: aPeer
	| protocol |

	protocol := NexProtocol new.
	protocol platform: platform.

	aSession platform: platform.
	aSession peer: aPeer.

	aSession onMessage: [ :data |
		| message |
		[
			message := protocol decode: data.
			(message includesKey: 'method')
				ifTrue: [
					| response |
					response := dispatcher dispatchRequest: message.
					response ifNotNil: [
						aSession send: (protocol encode: response)
					]
				]
				ifFalse: [
					aSession handleIncomingResponse: message
				]
		] on: Error do: [ :ex |
			aSession send: (protocol encode: (Dictionary new
				at: 'jsonrpc' put: '2.0';
				at: 'error' put: (Dictionary new
					at: 'code' put: -32700;
					at: 'message' put: 'Parse error';
					yourself);
				at: 'id' put: nil;
				yourself))
		]
	].

	aSession onClose: [
		self removePeer: aPeer id
	].

	aSession onError: [ :ex |
		Transcript
			show: 'NexNode - WebSocket-Fehler (Peer ';
			show: aPeer id printString;
			show: '): ';
			show: ex description;
			cr
	]! !

!NexNode methodsFor: 'private' stamp: 'schorsch 16/Dec/2026, 5:14:51 pm (UTC)'!
connectToHost: aHost port: aPort

	^ self connectToHost: aHost port: aPort onConnect: nil! !

!NexNode methodsFor: 'private' stamp: 'schorsch 16/Dec/2026, 5:14:37 pm (UTC)'!
connectToHost: aHost port: aPort onConnect: aBlock
	| peer session |

	peer := NexPeer new
		address: aHost;
		port: aPort;
		yourself.
	self addPeer: peer.

	session := NexSession new.
	self configureSession: session forPeer: peer.
	aBlock ifNotNil: [
		session onConnect: [ aBlock value: peer ]
	].
	session connect.

	^ peer! !

!NexNode methodsFor: 'private' stamp: 'schorsch 3/Nov/2026, 4:38:19 pm (UTC)'!
dispatcher: aDispatcher
	"Set the value of dispatcher"

	dispatcher := aDispatcher! !

!NexNode methodsFor: 'private' stamp: 'schorsch 3/Nov/2026, 4:48:59 pm (UTC)'!
markAsRunning

	state := #running! !

!NexNode methodsFor: 'private' stamp: 'schorsch 3/Nov/2026, 4:49:16 pm (UTC)'!
markAsStopped

	state := #stopped! !

!NexNode methodsFor: 'private' stamp: 'schorsch 9/Nov/2026, 1:13:12 pm (UTC)'!
newServer

	^ WebServer new! !

!NexNode methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:37:42 pm (UTC)'!
delegate
	"Answer the value of delegate"

	^ delegate! !

!NexNode methodsFor: 'accessing' stamp: 'schorsch 17/Nov/2026, 7:41:45 am (UTC)'!
delegate: aDelegate
	"Set the value of delegate"

	delegate := aDelegate.
	self dispatcher delegate: aDelegate.
! !

!NexNode methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:37:42 pm (UTC)'!
dispatcher
	"Answer the value of dispatcher"

	^ dispatcher! !

!NexNode methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 5:11:27 pm (UTC)'!
nexPeerID
	"Answer the value of nexPeerID"

	nexPeerID := nexPeerID + 1.
	^ nexPeerID! !

!NexNode methodsFor: 'accessing' stamp: 'schorsch 13/Dec/2026, 5:22:59 pm (UTC)'!
nexPeerID: anObject
	"Set the value of nexPeerID"

	nexPeerID := anObject! !

!NexNode methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:37:42 pm (UTC)'!
peers
	"Answer the value of peers"

	^ peers! !

!NexNode methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:39:08 pm (UTC)'!
peers: aPeerColl
	"Set the value of peers"

	peers := aPeerColl! !

!NexNode methodsFor: 'accessing' stamp: 'schorsch 13/Dec/2026, 5:22:59 pm (UTC)'!
platform
	"Answer the value of platform"

	^ platform! !

!NexNode methodsFor: 'accessing' stamp: 'schorsch 13/Dec/2026, 5:22:59 pm (UTC)'!
platform: anObject
	"Set the value of platform"

	platform := anObject! !

!NexNode methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:48:19 pm (UTC)'!
port

	^ self class defaultPort! !

!NexNode methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:37:42 pm (UTC)'!
server
	"Answer the value of server"

	^ server! !

!NexNode methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:38:40 pm (UTC)'!
server: aServer
	"Set the value of server"

	server := aServer! !

!NexNode methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:37:42 pm (UTC)'!
state
	"Answer the value of state"

	^ state! !

!NexNode methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:38:51 pm (UTC)'!
state: aState
	"Set the value of state"

	state := aState! !

!NexNode methodsFor: 'peers' stamp: 'schorsch 3/Nov/2026, 5:13:29 pm (UTC)'!
addPeer: aPeer
	| peerID |
	
	peerID := self nexPeerID.
	aPeer id: peerID.
	peers at: peerID put: aPeer.
	! !

!NexNode methodsFor: 'peers' stamp: 'schorsch 3/Nov/2026, 5:13:56 pm (UTC)'!
peerAt: anInteger

	^ peers at: anInteger ifAbsent: [nil]! !

!NexNode methodsFor: 'lifecycle' stamp: 'schorsch 3/Nov/2026, 5:16:10 pm (UTC)'!
removePeer: anInteger

	peers removeKey: anInteger ifAbsent: []! !

!NexNode methodsFor: 'lifecycle' stamp: 'schorsch 16/Dec/2026, 5:42:30 pm (UTC)'!
start

	^ self startOnPort: self class defaultPort! !

!NexNode methodsFor: 'lifecycle' stamp: 'schorsch 16/Dec/2026, 5:42:14 pm (UTC)'!
startOnPort: aPort

	state == #running ifTrue: [ ^ self ].

	[
		server := platform
			startServerOn: aPort
			path: '/p2p'
			onAccept: [ :ws | self acceptWebSocket: ws ].
		self markAsRunning
	] on: Error do: [ :exception |
		server := nil.
		self markAsStopped.
		exception pass
	]! !

!NexNode methodsFor: 'lifecycle' stamp: 'schorsch 13/Dec/2026, 5:24:25 pm (UTC)'!
stop

	state == #stopped ifTrue: [ ^ self ].

	peers valuesDo: [ :peer |
		peer session ifNotNil: [ :session |
			session disconnect
		]
	].

	platform stopServer: server.
	server := nil.

	self markAsStopped! !

!NexNode methodsFor: 'rpc' stamp: 'schorsch 17/Dec/2026, 4:18:48 pm (UTC)'!
broadcastNotification: aMethod params: aParams

	peers values copy do: [ :peer |
		(peer session notNil and: [ peer session isConnected ]) ifTrue: [
			[
				peer session
					sendNotification: aMethod
					params: aParams
			] on: Error do: [ :ex |
				Transcript
					show: 'NexNode - Broadcast-Fehler (Peer ';
					show: peer id printString;
					show: '): ';
					show: ex description;
					cr
			]
		]
	]! !

!NexNode methodsFor: 'rpc' stamp: 'schorsch 17/Dec/2026, 4:18:33 pm (UTC)'!
sendNotification: aMethod params: aParams toPeer: aPeerId
	| peer |

	peer := self peerAt: aPeerId.
	peer ifNil: [ self error: 'Unbekannter Peer: ', aPeerId printString ].
	peer session ifNil: [ self error: 'Peer hat keine aktive Session: ', aPeerId printString ].

	peer session
		sendNotification: aMethod
		params: aParams
! !

!NexNode methodsFor: 'rpc' stamp: 'schorsch 16/Dec/2026, 5:29:23 pm (UTC)'!
sendRequest: aMethod params: aParams toPeer: aPeerId

	^ self
		sendRequest: aMethod
		params: aParams
		toPeer: aPeerId
		timeoutMilliseconds: 5000! !

!NexNode methodsFor: 'rpc' stamp: 'schorsch 16/Dec/2026, 5:28:53 pm (UTC)'!
sendRequest: aMethod params: aParams toPeer: aPeerId timeoutMilliseconds: aTimeoutMs
	| peer |

	peer := self peerAt: aPeerId.
	peer ifNil: [ self error: 'Unbekannter Peer: ', aPeerId printString ].
	peer session ifNil: [ self error: 'Peer hat keine aktive Session: ', aPeerId printString ].

	^ peer session
		sendRequest: aMethod
		params: aParams
		timeoutMilliseconds: aTimeoutMs! !

!NexNode methodsFor: 'testing' stamp: 'schorsch 4/Nov/2026, 6:01:40 pm (UTC)'!
isRunning

	^ state == #running! !

!NexNode methodsFor: 'testing' stamp: 'schorsch 4/Nov/2026, 6:01:45 pm (UTC)'!
isStopped

	^ state == #stopped! !

!NexNode class methodsFor: 'defaults' stamp: 'schorsch 3/Nov/2026, 4:41:27 pm (UTC)'!
defaultDelegate

	^ NexBaseDelegate new.! !

!NexNode class methodsFor: 'defaults' stamp: 'schorsch 6/Nov/2026, 3:27:10 pm (UTC)'!
defaultDispatcher

	^NexDispatcher new.! !

!NexNode class methodsFor: 'defaults' stamp: 'schorsch 3/Nov/2026, 4:46:52 pm (UTC)'!
defaultPort

	^ 40400! !

!NexPeer methodsFor: 'testing' stamp: 'schorsch 3/Nov/2026, 5:19:29 pm (UTC)'!
isConnected

	^ session notNil! !

!NexPeer methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:53:24 pm (UTC)'!
address
	"Answer the value of address"

	^ address! !

!NexPeer methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 5:03:35 pm (UTC)'!
address: anAdress
	"Set the value of address"

	address := anAdress! !

!NexPeer methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:53:24 pm (UTC)'!
id
	"Answer the value of id"

	^ id! !

!NexPeer methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 5:03:18 pm (UTC)'!
id: anID
	"Set the value of id"

	id := anID! !

!NexPeer methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:53:24 pm (UTC)'!
port
	"Answer the value of port"

	^ port! !

!NexPeer methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 5:02:48 pm (UTC)'!
port: anInteger
	"Set the value of port"

	port := anInteger! !

!NexPeer methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:53:24 pm (UTC)'!
session
	"Answer the value of session"

	^ session! !

!NexPeer methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 5:03:00 pm (UTC)'!
session: aSession
	"Set the value of session"

	session := aSession! !

!NexPlatform methodsFor: 'websocket' stamp: 'schorsch 17/Dec/2026, 9:02:10 am (UTC)'!
connectWebSocketTo: aHost port: aPort path: aPath

	self subclassResponsibility! !

!NexPlatform methodsFor: 'server' stamp: 'schorsch 17/Dec/2026, 9:01:41 am (UTC)'!
startServerOn: aPort path: aPath onAccept: aBlock

	self subclassResponsibility
! !

!NexPlatform methodsFor: 'server' stamp: 'schorsch 17/Dec/2026, 9:01:53 am (UTC)'!
stopServer: aServer

	self subclassResponsibility! !

!NexPlatform methodsFor: 'json' stamp: 'schorsch 17/Dec/2026, 9:01:03 am (UTC)'!
jsonDecode: aString

	self subclassResponsibility
! !

!NexPlatform methodsFor: 'json' stamp: 'schorsch 17/Dec/2026, 9:01:15 am (UTC)'!
jsonEncode: anObject

	self subclassResponsibility! !

!NexPlatform class methodsFor: 'accessing' stamp: 'schorsch 17/Dec/2026, 8:59:22 am (UTC)'!
current

	Current ifNil: [
		self error: 'Keine NexPlatform registriert (z.B. NexCuisPlatform oder NexPharoPlatform laden).'
	].
	^ Current
! !

!NexPlatform class methodsFor: 'accessing' stamp: 'schorsch 17/Dec/2026, 8:59:37 am (UTC)'!
current: aPlatform

	Current := aPlatform
! !

!NexPlatform class methodsFor: 'accessing' stamp: 'schorsch 17/Dec/2026, 8:59:48 am (UTC)'!
reset

	Current := nil! !

!NexCuisPlatform methodsFor: 'server' stamp: 'schorsch 13/Dec/2026, 5:15:14 pm (UTC)'!
startServerOn: aPort path: aPath onAccept: aBlock
	| server |

	server := WebServer new.
	server addService: aPath action: [ :req |
		| ws |
		ws := req asWebSocket.
		ws timeout: 300.
		aBlock value: ws
	].

	[
		server listenOn: aPort
	] on: Error do: [ :exception |
		[ server destroy ] on: Error do: [ :ex | ].
		exception pass
	].

	^ server
	! !

!NexCuisPlatform methodsFor: 'server' stamp: 'schorsch 13/Dec/2026, 5:15:25 pm (UTC)'!
stopServer: aServer

	aServer ifNil: [ ^ self ].
	[ aServer destroy ] on: Error do: [ :ex |
		Transcript
			show: 'NexCuisPlatform: Fehler beim Stoppen des Servers: ';
			show: ex description;
			cr
	]! !

!NexCuisPlatform methodsFor: 'websocket - private' stamp: 'schorsch 15/Dec/2026, 4:02:43 pm (UTC)'!
handshakeRequestFor: aHost port: aPort path: aPath key: aKey
	| crlf |
	
	crlf := String crlfString.

	^ String streamContents: [ :request |
		request
			nextPutAll: 'GET ', aPath, ' HTTP/1.1', crlf;
			nextPutAll: 'Host: ', aHost, ':', aPort printString, crlf;
			nextPutAll: 'Upgrade: websocket', crlf;
			nextPutAll: 'Connection: Upgrade', crlf;
			nextPutAll: 'Sec-WebSocket-Key: ', aKey, crlf;
			nextPutAll: 'Sec-WebSocket-Version: 13', crlf;
			nextPutAll: crlf
	]
! !

!NexCuisPlatform methodsFor: 'websocket - private' stamp: 'schorsch 15/Dec/2026, 4:03:18 pm (UTC)'!
performHandshakeOn: aStream host: aHost port: aPort path: aPath key: aKey
	| request statusLine headers |

	request := self
		handshakeRequestFor: aHost
		port: aPort
		path: aPath
		key: aKey.

	aStream nextPutAll: request.
	aStream flush.

	statusLine := aStream upToAll: String crlfString.
	headers := WebUtils readHeadersFrom: aStream.

	^ self
		validateHandshakeStatus: statusLine
		headers: headers
		key: aKey
		! !

!NexCuisPlatform methodsFor: 'websocket - private' stamp: 'schorsch 15/Dec/2026, 4:03:40 pm (UTC)'!
validateHandshakeStatus: aStatusLine headers: aHeaders key: aKey
	| acceptHeader upgradeHeader connectionHeader expectedAccept |
	
	(aStatusLine beginsWith: 'HTTP/1.1 101 ')
		ifFalse: [ ^ false ].

	upgradeHeader := aHeaders
		detect: [ :each | each key asLowercase = 'upgrade' ]
		ifNone: [ ^ false ].

	upgradeHeader value asLowercase = 'websocket'
		ifFalse: [ ^ false ].

	connectionHeader := aHeaders
		detect: [ :each | each key asLowercase = 'connection' ]
		ifNone: [ ^ false ].

	(connectionHeader value asLowercase includesSubString: 'upgrade')
		ifFalse: [ ^ false ].
		
	acceptHeader := aHeaders
		detect: [ :each | each key asLowercase = 'sec-websocket-accept' ]
		ifNone: [ ^ false ].

	expectedAccept := WebUtils webSocketHash13: aKey.

	^ acceptHeader value = expectedAccept
	! !

!NexCuisPlatform methodsFor: 'websocket' stamp: 'schorsch 17/Dec/2026, 9:11:35 am (UTC)'!
connectWebSocketTo: aHost port: aPort path: aPath
	| stream key ws |

	stream := SocketStream
		openConnectionToHostNamed: aHost
		port: aPort.
	stream timeout: 300.

	"key := NexCSPRNG generateWebSocketKey."
	key := self class generateWebSocketKey.

	(self
		performHandshakeOn: stream
		host: aHost
		port: aPort
		path: aPath
		key: key)
			ifFalse: [
				[ stream close ] on: Error do: [ :ex | ].
				self error: 'WebSocket RFC 6455 handshake failed'
			].

	ws := WebSocket13 on: stream.
	ws masking: true.
	^ ws
	! !

!NexCuisPlatform methodsFor: 'json' stamp: 'schorsch 13/Dec/2026, 5:13:36 pm (UTC)'!
jsonDecode: aString

	^ Json readFrom: aString readStream
	! !

!NexCuisPlatform methodsFor: 'json' stamp: 'schorsch 13/Dec/2026, 5:14:22 pm (UTC)'!
jsonEncode: anObject

	^ Json render: anObject
	! !

!NexCuisPlatform class methodsFor: 'crypto' stamp: 'schorsch 17/Dec/2026, 9:16:49 am (UTC)'!
generateWebSocketKey

	"Erzeugt 16 Zufallsbytes und liefert deren Base64-Repräsentation"
	^ (self randomBytes: 16) base64Encoded! !

!NexCuisPlatform class methodsFor: 'crypto' stamp: 'schorsch 16/Dec/2026, 4:57:26 pm (UTC)'!
randomBytes: count
	"Returns a ByteArray of count cryptographically strong pseudo-random bytes."

	| urandom out entropy sha digest |

	count <= 0 ifTrue: [ ^ #[] ].

	"1. POSIX (/dev/urandom)"
	[
		urandom := '/dev/urandom' asFileEntry.
		urandom exists ifTrue: [
			^ urandom readStreamDo: [ :stream |
				stream binary.
				(stream next: count) asByteArray ] ]
	] on: Error do: [ :ex | "use fallback" ].

	"2. Cross-Platform Standalone Fallback"
	out := WriteStream on: (ByteArray new: count).
	sha := SecureHashAlgorithm256 new.
	[ out position < count ] whileTrue: [
		entropy := String streamContents: [ :strm |
			strm
				nextPutAll: Time millisecondClockValue printString;
				nextPut: $-;
				nextPutAll: Time localMicrosecondClock printString;
				nextPut: $-;
				nextPutAll: Processor activeProcess identityHash printString;
				nextPut: $-;
				nextPutAll: Object new identityHash printString;
				nextPut: $-;
				nextPutAll: (Random new next * 16rFFFFFFFF) truncated printString ].
		digest := sha hashMessage: entropy asUtf8Bytes.
		1 to: 32 do: [ :i | out nextPut: (digest digitAt: i) ]
	].
	^ out contents copyFrom: 1 to: count
	! !

!NexCuisPlatform class methodsFor: 'initialization' stamp: 'schorsch 17/Dec/2026, 9:03:33 am (UTC)'!
initialize

	NexPlatform current: self new! !

!NexProtocol methodsFor: 'initialization' stamp: 'schorsch 17/Dec/2026, 9:05:03 am (UTC)'!
initialize

	super initialize.
	
	platform := NexPlatform current
! !

!NexProtocol methodsFor: 'decoding' stamp: 'schorsch 13/Dec/2026, 5:19:11 pm (UTC)'!
decode: aString

	^ platform jsonDecode: aString
! !

!NexProtocol methodsFor: 'encoding' stamp: 'schorsch 13/Dec/2026, 5:19:29 pm (UTC)'!
encode: aMessage

	^ platform jsonEncode: aMessage! !

!NexProtocol methodsFor: 'accessing' stamp: 'schorsch 13/Dec/2026, 5:16:30 pm (UTC)'!
platform
	"Answer the value of platform"

	^ platform! !

!NexProtocol methodsFor: 'accessing' stamp: 'schorsch 13/Dec/2026, 5:16:30 pm (UTC)'!
platform: anObject
	"Set the value of platform"

	platform := anObject! !

!NexSession methodsFor: 'lifecycle' stamp: 'schorsch 16/Dec/2026, 8:18:24 am (UTC)'!
adoptWebSocket: aWebSocket

	webSocket := NexWebSocket new.
	webSocket platform: platform.
	webSocket adopt: aWebSocket.
	self attachHandlersToWebSocket.
	self markAsConnected.
	peer ifNotNil: [
		peer session: self
	]! !

!NexSession methodsFor: 'lifecycle' stamp: 'schorsch 16/Dec/2026, 8:19:43 am (UTC)'!
connect

	self connectToPath: '/p2p'! !

!NexSession methodsFor: 'lifecycle' stamp: 'schorsch 16/Dec/2026, 8:19:18 am (UTC)'!
connectToPath: aPath

	self isConnected ifTrue: [ ^ self ].
	peer ifNil: [ self error: 'NexSession benötigt einen Peer zum Verbinden' ].

	webSocket := NexWebSocket new.
	webSocket platform: platform.
	self attachHandlersToWebSocket.

	webSocket onConnect: [
		self markAsConnected.
		peer ifNotNil: [
			peer session: self
		].
		connectHandler ifNotNil: [
			connectHandler value
		].
		webSocket run
	].

	webSocket
		connectTo: peer address
		port: peer port
		path: aPath! !

!NexSession methodsFor: 'lifecycle' stamp: 'schorsch 16/Dec/2026, 5:27:29 pm (UTC)'!
disconnect
	| handlers |

	self isDisconnected ifTrue: [ ^ self ].

	handlers := requestMutex critical: [
		| values |
		values := pendingRequests values.
		pendingRequests removeAll.
		values
	].
	handlers do: [ :each |
		each value: (Dictionary new
			at: 'jsonrpc' put: '2.0';
			at: 'error' put: (Dictionary new
				at: 'code' put: -32000;
				at: 'message' put: 'Session disconnected';
				yourself);
			yourself)
	].

	webSocket ifNotNil: [
		webSocket close.
		webSocket := nil
	].
	peer ifNotNil: [
		peer session == self ifTrue: [
			peer session: nil
		]
	].
	self markAsDisconnected! !

!NexSession methodsFor: 'lifecycle' stamp: 'schorsch 9/Nov/2026, 8:48:26 am (UTC)'!
run

	webSocket run! !

!NexSession methodsFor: 'accessing' stamp: 'schorsch 17/Dec/2026, 5:40:57 pm (UTC)'!
authenticated

	^ authenticated! !

!NexSession methodsFor: 'accessing' stamp: 'schorsch 17/Dec/2026, 5:41:10 pm (UTC)'!
authenticated: aBoolean

	authenticated := aBoolean! !

!NexSession methodsFor: 'accessing' stamp: 'schorsch 4/Nov/2026, 5:55:30 pm (UTC)'!
peer
	"Answer the value of peer"

	^ peer! !

!NexSession methodsFor: 'accessing' stamp: 'schorsch 4/Nov/2026, 6:02:45 pm (UTC)'!
peer: aPeer
	"Set the value of peer"

	peer := aPeer! !

!NexSession methodsFor: 'accessing' stamp: 'schorsch 16/Dec/2026, 8:16:33 am (UTC)'!
platform

	^ platform! !

!NexSession methodsFor: 'accessing' stamp: 'schorsch 16/Dec/2026, 8:16:51 am (UTC)'!
platform: aPlatform

	platform := aPlatform! !

!NexSession methodsFor: 'accessing' stamp: 'schorsch 4/Nov/2026, 5:55:30 pm (UTC)'!
state
	"Answer the value of state"

	^ state! !

!NexSession methodsFor: 'accessing' stamp: 'schorsch 4/Nov/2026, 5:55:30 pm (UTC)'!
state: anObject
	"Set the value of state"

	state := anObject! !

!NexSession methodsFor: 'accessing' stamp: 'schorsch 4/Nov/2026, 6:25:44 pm (UTC)'!
webSocket
	"Answer the value of socket"

	^ webSocket! !

!NexSession methodsFor: 'rpc' stamp: 'schorsch 16/Dec/2026, 5:27:09 pm (UTC)'!
handleIncomingResponse: aMessage
	| id handler |

	id := aMessage at: 'id' ifAbsent: [ ^ self ].
	handler := requestMutex critical: [
		pendingRequests removeKey: id ifAbsent: [ nil ]
	].

	handler ifNotNil: [
		handler value: aMessage
	]! !

!NexSession methodsFor: 'rpc' stamp: 'schorsch 17/Dec/2026, 4:16:58 pm (UTC)'!
sendNotification: aMethod params: aParams
	| protocol notification |

	self isConnected ifFalse: [
		self error: 'Keine aktive Session'
	].

	protocol := NexProtocol new.
	protocol platform: platform.

	notification := Dictionary new
		at: 'jsonrpc' put: '2.0';
		at: 'method' put: aMethod;
		yourself.
	aParams ifNotNil: [
		notification at: 'params' put: aParams
	].

	self send: (protocol encode: notification)! !

!NexSession methodsFor: 'rpc' stamp: 'schorsch 16/Dec/2026, 5:25:15 pm (UTC)'!
sendRequest: aMethod params: aParams onResponse: aBlock
	| id protocol request |

	self isConnected ifFalse: [
		self error: 'Keine aktive Session'
	].

	id := self nextRequestId.
	protocol := NexProtocol new.
	protocol platform: platform.

	request := Dictionary new
		at: 'jsonrpc' put: '2.0';
		at: 'method' put: aMethod;
		at: 'id' put: id;
		yourself.
	aParams ifNotNil: [
		request at: 'params' put: aParams
	].

	requestMutex critical: [
		pendingRequests at: id put: aBlock
	].

	self send: (protocol encode: request).
	^ id! !

!NexSession methodsFor: 'rpc' stamp: 'schorsch 16/Dec/2026, 5:36:50 pm (UTC)'!
sendRequest: aMethod params: aParams timeoutMilliseconds: aTimeoutMs
	| semaphore responseMessage requestId timedOut |

	semaphore := Semaphore new.
	responseMessage := nil.

	requestId := self
		sendRequest: aMethod
		params: aParams
		onResponse: [ :msg |
			responseMessage := msg.
			semaphore signal
		].
	
	timedOut := semaphore waitTimeoutMSecs: aTimeoutMs.
	timedOut ifTrue: [
		requestMutex critical: [ pendingRequests removeKey: requestId ifAbsent: [ nil ] ].
		self error: 'JSON-RPC Request Timeout: ', aMethod
	].

	(responseMessage includesKey: 'error') ifTrue: [
		| err |
		err := responseMessage at: 'error'.
		self error: (err at: 'message' ifAbsent: [ 'JSON-RPC Error' ])
	].

	^ responseMessage at: 'result' ifAbsent: [ nil ]! !

!NexSession methodsFor: 'private' stamp: 'schorsch 16/Dec/2026, 8:17:51 am (UTC)'!
attachHandlersToWebSocket

	webSocket ifNil: [ ^ self ].
	messageHandler ifNotNil: [ webSocket onMessage: messageHandler ].
	closeHandler ifNotNil: [ webSocket onClose: closeHandler ].
	errorHandler ifNotNil: [ webSocket onError: errorHandler ]! !

!NexSession methodsFor: 'private' stamp: 'schorsch 4/Nov/2026, 6:04:36 pm (UTC)'!
markAsConnected

	state := #connected! !

!NexSession methodsFor: 'private' stamp: 'schorsch 4/Nov/2026, 6:04:52 pm (UTC)'!
markAsDisconnected

	state := #disconnected! !

!NexSession methodsFor: 'private' stamp: 'schorsch 16/Dec/2026, 5:24:34 pm (UTC)'!
nextRequestId

	^ requestMutex critical: [
		nextRequestId := nextRequestId + 1.
		nextRequestId
	]! !

!NexSession methodsFor: 'testing' stamp: 'schorsch 17/Dec/2026, 5:41:20 pm (UTC)'!
isAuthenticated

	^ authenticated = true! !

!NexSession methodsFor: 'testing' stamp: 'schorsch 4/Nov/2026, 6:00:33 pm (UTC)'!
isConnected

	^ state == #connected! !

!NexSession methodsFor: 'testing' stamp: 'schorsch 4/Nov/2026, 6:00:46 pm (UTC)'!
isDisconnected

	^ state == #disconnected! !

!NexSession methodsFor: 'events-triggering' stamp: 'schorsch 16/Dec/2026, 8:20:05 am (UTC)'!
onClose: aBlock

	closeHandler := aBlock.
	webSocket ifNotNil: [ webSocket onClose: aBlock ]! !

!NexSession methodsFor: 'events-triggering' stamp: 'schorsch 16/Dec/2026, 8:20:21 am (UTC)'!
onConnect: aBlock

	connectHandler := aBlock! !

!NexSession methodsFor: 'events-triggering' stamp: 'schorsch 16/Dec/2026, 8:20:35 am (UTC)'!
onError: aBlock

	errorHandler := aBlock.
	webSocket ifNotNil: [ webSocket onError: aBlock ]! !

!NexSession methodsFor: 'events-triggering' stamp: 'schorsch 16/Dec/2026, 8:20:52 am (UTC)'!
onMessage: aBlock

	messageHandler := aBlock.
	webSocket ifNotNil: [ webSocket onMessage: aBlock ]! !

!NexSession methodsFor: 'initialization' stamp: 'schorsch 17/Dec/2026, 5:40:40 pm (UTC)'!
initialize

	super initialize.
	
	platform := NexPlatform current.
	authenticated := false.
	nextRequestId := 0.
	pendingRequests := Dictionary new.
	requestMutex := Mutex new! !

!NexSession methodsFor: 'sending' stamp: 'schorsch 4/Nov/2026, 6:34:21 pm (UTC)'!
send: aString

	self isConnected ifFalse: [
		self error: 'Keine aktive Session'
	].
	webSocket send: aString! !

!NexWebSocket methodsFor: 'private' stamp: 'schorsch 4/Nov/2026, 6:22:04 pm (UTC)'!
markAsConnected

	state := #connected! !

!NexWebSocket methodsFor: 'private' stamp: 'schorsch 4/Nov/2026, 6:22:17 pm (UTC)'!
markAsDisconnected

	state := #disconnected! !

!NexWebSocket methodsFor: 'testing' stamp: 'schorsch 4/Nov/2026, 6:20:51 pm (UTC)'!
isConnected

	^ state == #connected! !

!NexWebSocket methodsFor: 'testing' stamp: 'schorsch 4/Nov/2026, 6:21:08 pm (UTC)'!
isDisconnected

	^ state == #disconnected! !

!NexWebSocket methodsFor: 'accessing' stamp: 'schorsch 15/Dec/2026, 4:40:13 pm (UTC)'!
closeHandler
	"Answer the value of closeHandler"

	^ closeHandler! !

!NexWebSocket methodsFor: 'accessing' stamp: 'schorsch 15/Dec/2026, 4:40:13 pm (UTC)'!
closeHandler: anObject
	"Set the value of closeHandler"

	closeHandler := anObject! !

!NexWebSocket methodsFor: 'accessing' stamp: 'schorsch 15/Dec/2026, 4:40:13 pm (UTC)'!
connectHandler
	"Answer the value of connectHandler"

	^ connectHandler! !

!NexWebSocket methodsFor: 'accessing' stamp: 'schorsch 15/Dec/2026, 4:40:13 pm (UTC)'!
connectHandler: anObject
	"Set the value of connectHandler"

	connectHandler := anObject! !

!NexWebSocket methodsFor: 'accessing' stamp: 'schorsch 15/Dec/2026, 4:40:13 pm (UTC)'!
errorHandler
	"Answer the value of errorHandler"

	^ errorHandler! !

!NexWebSocket methodsFor: 'accessing' stamp: 'schorsch 15/Dec/2026, 4:40:13 pm (UTC)'!
errorHandler: anObject
	"Set the value of errorHandler"

	errorHandler := anObject! !

!NexWebSocket methodsFor: 'accessing' stamp: 'schorsch 15/Dec/2026, 4:40:13 pm (UTC)'!
messageHandler
	"Answer the value of messageHandler"

	^ messageHandler! !

!NexWebSocket methodsFor: 'accessing' stamp: 'schorsch 15/Dec/2026, 4:40:13 pm (UTC)'!
messageHandler: anObject
	"Set the value of messageHandler"

	messageHandler := anObject! !

!NexWebSocket methodsFor: 'accessing' stamp: 'schorsch 15/Dec/2026, 4:40:13 pm (UTC)'!
platform
	"Answer the value of platform"

	^ platform! !

!NexWebSocket methodsFor: 'accessing' stamp: 'schorsch 15/Dec/2026, 4:40:13 pm (UTC)'!
platform: anObject
	"Set the value of platform"

	platform := anObject! !

!NexWebSocket methodsFor: 'accessing' stamp: 'schorsch 15/Dec/2026, 4:40:13 pm (UTC)'!
process
	"Answer the value of process"

	^ process! !

!NexWebSocket methodsFor: 'accessing' stamp: 'schorsch 15/Dec/2026, 4:40:13 pm (UTC)'!
process: anObject
	"Set the value of process"

	process := anObject! !

!NexWebSocket methodsFor: 'accessing' stamp: 'schorsch 4/Nov/2026, 6:19:50 pm (UTC)'!
state
	"Answer the value of state"

	^ state! !

!NexWebSocket methodsFor: 'accessing' stamp: 'schorsch 4/Nov/2026, 6:20:21 pm (UTC)'!
state: aState
	"Set the value of state"

	state := aState! !

!NexWebSocket methodsFor: 'accessing' stamp: 'schorsch 4/Nov/2026, 6:19:50 pm (UTC)'!
webSocket
	"Answer the value of webSocket"

	^ webSocket! !

!NexWebSocket methodsFor: 'accessing' stamp: 'schorsch 4/Nov/2026, 6:20:09 pm (UTC)'!
webSocket: aWebSocket
	"Set the value of webSocket"

	webSocket := aWebSocket! !

!NexWebSocket methodsFor: 'sending' stamp: 'schorsch 15/Dec/2026, 4:46:52 pm (UTC)'!
send: aString

	webSocket send: aString! !

!NexWebSocket methodsFor: 'lifecycle' stamp: 'schorsch 15/Dec/2026, 4:42:42 pm (UTC)'!
adopt: aWebSocket

	webSocket := aWebSocket.
	state := #connected.

	messageHandler ifNotNil: [
		webSocket onMessage: messageHandler
	].
	closeHandler ifNotNil: [
		webSocket onClose: closeHandler
	].
	errorHandler ifNotNil: [
		webSocket onError: errorHandler
	]! !

!NexWebSocket methodsFor: 'lifecycle' stamp: 'schorsch 15/Dec/2026, 4:43:12 pm (UTC)'!
close

	state == #connecting ifTrue: [
		process ifNotNil: [
			process == Processor activeProcess ifFalse: [
				process terminate
			]
		]
	].

	webSocket ifNotNil: [
		[ webSocket close ] on: Error do: [ :ex | ].
		webSocket := nil
	].
	state := #disconnected! !

!NexWebSocket methodsFor: 'lifecycle' stamp: 'schorsch 15/Dec/2026, 4:43:41 pm (UTC)'!
connectTo: aHost port: aPort path: aPath

	state == #connecting ifTrue: [ ^ self ].
	state == #connected ifTrue: [ ^ self ].

	state := #connecting.

	process := [
		[
			[
				self connectToSynchronously: aHost port: aPort path: aPath
			] on: Error do: [ :ex |
				self triggerError: ex
			]
		] ensure: [
			process := nil
		]
	] newProcess.

	process resume! !

!NexWebSocket methodsFor: 'lifecycle' stamp: 'schorsch 15/Dec/2026, 4:44:03 pm (UTC)'!
connectToSynchronously: aHost port: aPort path: aPath
	| rawSocket |

	rawSocket := platform
		connectWebSocketTo: aHost
		port: aPort
		path: aPath.

	self adopt: rawSocket.
	self triggerConnect! !

!NexWebSocket methodsFor: 'lifecycle' stamp: 'schorsch 15/Dec/2026, 4:44:28 pm (UTC)'!
run

	webSocket run! !

!NexWebSocket methodsFor: 'initialization' stamp: 'schorsch 17/Dec/2026, 9:05:20 am (UTC)'!
initialize

	super initialize.
	
	platform := NexPlatform current.
	state := #disconnected! !

!NexWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 15/Dec/2026, 4:44:49 pm (UTC)'!
onClose: aBlock

	closeHandler := aBlock.
	webSocket ifNotNil: [
		webSocket onClose: aBlock
	]! !

!NexWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 15/Dec/2026, 4:45:09 pm (UTC)'!
onConnect: aBlock

	connectHandler := aBlock! !

!NexWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 15/Dec/2026, 4:45:32 pm (UTC)'!
onError: aBlock

	errorHandler := aBlock.
	webSocket ifNotNil: [
		webSocket onError: aBlock
	]! !

!NexWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 15/Dec/2026, 4:45:52 pm (UTC)'!
onMessage: aBlock

	messageHandler := aBlock.
	webSocket ifNotNil: [
		webSocket onMessage: aBlock
	]! !

!NexWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 15/Dec/2026, 4:46:16 pm (UTC)'!
triggerConnect

	state := #connected.
	connectHandler ifNotNil: [
		connectHandler value
	]! !

!NexWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 15/Dec/2026, 4:46:35 pm (UTC)'!
triggerError: anError

	self close.
	errorHandler ifNotNil: [
		errorHandler value: anError
	]! !

!NexBaseDelegate methodsFor: 'rpc methods' stamp: 'schorsch 17/Dec/2026, 6:05:11 pm (UTC)'!
auth: params

	^ self auth: params forSession: nil! !

!NexBaseDelegate methodsFor: 'rpc methods' stamp: 'schorsch 17/Dec/2026, 6:05:39 pm (UTC)'!
auth: params forSession: aSession

	authenticator ifNil: [
		aSession ifNotNil: [ aSession authenticated: true ].
		^ Dictionary new
			at: 'authenticated' put: true;
			yourself
	].

	^ authenticator authenticate: params forSession: aSession! !

!NexBaseDelegate methodsFor: 'rpc methods' stamp: 'schorsch 9/Nov/2026, 12:28:30 pm (UTC)'!
echo: anObject

	^ anObject! !

!NexBaseDelegate methodsFor: 'rpc methods' stamp: 'schorsch 6/Nov/2026, 3:22:43 pm (UTC)'!
ping

	^ DateAndTime now asString! !

!NexBaseDelegate methodsFor: 'dispatching' stamp: 'schorsch 17/Dec/2026, 7:59:32 am (UTC)'!
invokeMethod: aMethodName withParams: aParams
	| preferUnary selector |

	preferUnary := aParams isNil.
	selector := self selectorForMethod: aMethodName hasParams: preferUnary not.

	(self respondsTo: selector) ifFalse: [
		selector := self selectorForMethod: aMethodName hasParams: preferUnary
	].

	^ selector numArgs = 0
		ifTrue: [ self perform: selector ]
		ifFalse: [ self perform: selector with: aParams ]! !

!NexBaseDelegate methodsFor: 'dispatching' stamp: 'schorsch 17/Dec/2026, 6:04:36 pm (UTC)'!
invokeMethod: aMethodName withParams: aParams forSession: aSession
	| result |

	(self requiresAuthentication
		and: [ (self publicMethods includes: aMethodName) not ]
		and: [ aSession isNil or: [ aSession isAuthenticated not ] ]) ifTrue: [
			self error: 'Unauthorized'
	].

	aMethodName = 'system.auth' ifTrue: [
		^ self auth: aParams forSession: aSession
	].

	result := self invokeMethod: aMethodName withParams: aParams.
	^ result! !

!NexBaseDelegate methodsFor: 'dispatching' stamp: 'schorsch 17/Dec/2026, 7:59:18 am (UTC)'!
selectorForMethod: aMethodName hasParams: aBoolean
	| dotIndex localPart parts |

	dotIndex := aMethodName indexOf: $..
	localPart := dotIndex > 0
		ifTrue: [ aMethodName copyFrom: dotIndex + 1 to: aMethodName size ]
		ifFalse: [ aMethodName ].

	parts := localPart findTokens: '.'.
	^ (String streamContents: [ :s |
		s nextPutAll: parts first.
		2 to: parts size do: [ :i |
			s nextPutAll: (parts at: i) capitalized
		].
		aBoolean ifTrue: [ s nextPut: $: ]
	]) asSymbol
! !

!NexBaseDelegate methodsFor: 'validation' stamp: 'schorsch 17/Dec/2026, 6:03:48 pm (UTC)'!
handlesMethod: aString

	^ #('system.echo' 'system.ping' 'system.auth') includes: aString.

"
	^ (#('custom.greet' 'billing.invoice.create') includes: aString) or: [ super handlesMethod: aString ])
"! !

!NexBaseDelegate methodsFor: 'authentification' stamp: 'schorsch 17/Dec/2026, 6:08:36 pm (UTC)'!
publicMethods
	"Methods allowed before a session is authenticated."

	^ #('system.auth' 'system.ping' 'system.echo')! !

!NexBaseDelegate methodsFor: 'authentification' stamp: 'schorsch 17/Dec/2026, 6:03:05 pm (UTC)'!
requiresAuthentication

	^ authenticator notNil and: [ authenticator requiresAuthentication ]! !

!NexBaseDelegate methodsFor: 'accessing' stamp: 'schorsch 17/Dec/2026, 6:02:20 pm (UTC)'!
authenticator
	"Answer the value of authenticator"

	^ authenticator! !

!NexBaseDelegate methodsFor: 'accessing' stamp: 'schorsch 17/Dec/2026, 6:02:20 pm (UTC)'!
authenticator: anObject
	"Set the value of authenticator"

	authenticator := anObject! !
NexCuisPlatform initialize!

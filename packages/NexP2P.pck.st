'From Cuis7.9 [latest update: #8340] on 17 November 2026 at 9:17:19 am'!
'Description '!
!provides: 'NexP2P' '1.7.1'!
!requires: 'WebClient' '1.39.1' '1.*.*'!
!requires: 'JSON' '1.29.0' '1.*.*'!
!requires: 'NexCryto' '1.3.0' '1.*.*'!
SystemOrganization addCategory: #NexP2P!
SystemOrganization addCategory: #'NexP2P-Core'!
SystemOrganization addCategory: #'NexP2P-Delegate'!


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
	instanceVariableNames: 'peers delegate dispatcher server state nexPeerID'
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

!classDefinition: #NexProtocol category: #'NexP2P-Core'!
Object subclass: #NexProtocol
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Core'!
!classDefinition: 'NexProtocol class' category: #'NexP2P-Core'!
NexProtocol class
	instanceVariableNames: ''!

!classDefinition: #NexSession category: #'NexP2P-Core'!
Object subclass: #NexSession
	instanceVariableNames: 'peer webSocket state'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Core'!
!classDefinition: 'NexSession class' category: #'NexP2P-Core'!
NexSession class
	instanceVariableNames: ''!

!classDefinition: #NexWebSocket category: #'NexP2P-Core'!
Object subclass: #NexWebSocket
	instanceVariableNames: 'webSocket state'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Core'!
!classDefinition: 'NexWebSocket class' category: #'NexP2P-Core'!
NexWebSocket class
	instanceVariableNames: ''!

!classDefinition: #NexBaseDelegate category: #'NexP2P-Delegate'!
Object subclass: #NexBaseDelegate
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2P-Delegate'!
!classDefinition: 'NexBaseDelegate class' category: #'NexP2P-Delegate'!
NexBaseDelegate class
	instanceVariableNames: ''!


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

!NexCuisWebSocket methodsFor: 'lifecycle' stamp: 'schorsch 12/Nov/2026, 3:43:27 pm (UTC)'!
connectToSynchronously: aHost port: aPort path: aPath
	| key |

	stream := SocketStream
		openConnectionToHostNamed: aHost
		port: aPort.

	stream timeout: 300.

	key := NexCSPRNG generateWebSocketKey.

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

!NexDispatcher methodsFor: 'dispatching' stamp: 'schorsch 9/Nov/2026, 8:45:16 am (UTC)'!
dispatchRequest: aRequest
	| method params selector result |

	method := aRequest at: 'method' ifAbsent: [nil].
	params := aRequest at: 'params' ifAbsent: [nil].

	(delegate handlesMethod: method) ifFalse: [
		^ Dictionary new
			at: 'jsonrpc' put: '2.0';
			at: 'error' put: (
				Dictionary new
					at: 'code' put: -32601;
					at: 'message' put: 'Method not found';
					yourself);
			at: 'id' put: (aRequest at: 'id' ifAbsent: [nil]);
			yourself
	].

	selector := method = 'system.ping'
		ifTrue: [#ping]
		ifFalse: [#echo:].

	result := selector numArgs = 0
		ifTrue: [delegate perform: selector]
		ifFalse: [delegate perform: selector with: params].

	^ Dictionary new
		at: 'jsonrpc' put: '2.0';
		at: 'result' put: result;
		at: 'id' put: (aRequest at: 'id' ifAbsent: [nil]);
		yourself
		! !

!NexDispatcher methodsFor: 'accessing' stamp: 'schorsch 6/Nov/2026, 3:24:28 pm (UTC)'!
delegate
	"Answer the value of delegate"

	^ delegate! !

!NexDispatcher methodsFor: 'accessing' stamp: 'schorsch 6/Nov/2026, 3:24:28 pm (UTC)'!
delegate: anObject
	"Set the value of delegate"

	delegate := anObject! !

!NexNode methodsFor: 'initialization' stamp: 'schorsch 6/Nov/2026, 3:35:28 pm (UTC)'!
initialize
	
	super initialize.
	
	peers := Dictionary new.
	
	delegate := self class defaultDelegate.
	dispatcher := self class defaultDispatcher.
	dispatcher delegate: delegate.
	
	nexPeerID := 0.
	state := #stopped! !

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

!NexNode methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:37:42 pm (UTC)'!
peers
	"Answer the value of peers"

	^ peers! !

!NexNode methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:39:08 pm (UTC)'!
peers: aPeerColl
	"Set the value of peers"

	peers := aPeerColl! !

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

!NexNode methodsFor: 'connection' stamp: 'schorsch 9/Nov/2026, 8:46:12 am (UTC)'!
acceptWebSocket: aWebSocket
	| peer session protocol |

	peer := NexPeer new.
	self addPeer: peer.

	session := NexSession new.
	session peer: peer.
	session adoptWebSocket: aWebSocket.

	protocol := NexProtocol new.

	session onMessage: [ :data |
		| request response |
		request := protocol decode: data.
		response := dispatcher dispatchRequest: request.
		response ifNotNil: [
			session send: (protocol encode: response)
		]
	].

	session onClose: [
		self removePeer: peer id
	].
	session onError: [ :ex |
		Transcript
			show: 'NexNode>>acceptWebSocket: - WebSocket-Fehler: ';
			show: ex description;
			cr
	].

	session run
	! !

!NexNode methodsFor: 'lifecycle' stamp: 'schorsch 3/Nov/2026, 5:16:10 pm (UTC)'!
removePeer: anInteger

	peers removeKey: anInteger ifAbsent: []! !

!NexNode methodsFor: 'lifecycle' stamp: 'schorsch 9/Nov/2026, 1:13:45 pm (UTC)'!
start

	state == #running ifTrue: [^ self].

	server := self newServer.
	server addService: '/p2p' action: [ :req |
		| ws |
		Transcript show: 'NexNode>>start - WebSocket-Anfrage'; cr.

		ws := req asWebSocket.
		Transcript show: 'NexNode>>start - WebSocket erzeugt'; cr.
		ws timeout: 300.

		self acceptWebSocket: ws
	].

	[
		server listenOn: self class defaultPort.
		self markAsRunning
	] on: Error do: [ :exception |
		server ifNotNil: [server destroy].
		server := nil.
		self markAsStopped.
		exception pass
	].
! !

!NexNode methodsFor: 'lifecycle' stamp: 'schorsch 5/Nov/2026, 9:26:55 am (UTC)'!
stop

	state == #stopped ifTrue: [^ self].

	peers valuesDo: [ :peer |
		peer session ifNotNil: [ :session |
			session disconnect
		]
	].

	server ifNotNil: [
		[ server destroy ] on: Error do: [ :ex |
			Transcript show: 'NexNode: Fehler beim Stoppen des Servers: ';
				show: ex description; cr
		].
		server := nil
	].

	self markAsStopped
	! !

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

!NexProtocol methodsFor: 'decoding' stamp: 'schorsch 4/Nov/2026, 6:44:23 pm (UTC)'!
decode: aString

	^ Json readFrom: aString readStream! !

!NexProtocol methodsFor: 'encoding' stamp: 'schorsch 4/Nov/2026, 6:44:11 pm (UTC)'!
encode: aMessage

	^ Json render: aMessage! !

!NexSession methodsFor: 'lifecycle' stamp: 'schorsch 9/Nov/2026, 8:47:29 am (UTC)'!
adoptWebSocket: aWebSocket

	webSocket := NexWebSocket new.
	webSocket adopt: aWebSocket.
	self markAsConnected.
	peer ifNotNil: [
		peer session: self
	]! !

!NexSession methodsFor: 'lifecycle' stamp: 'schorsch 4/Nov/2026, 6:09:56 pm (UTC)'!
connect
	"Establish a WebSocket connection to the peer."! !

!NexSession methodsFor: 'lifecycle' stamp: 'schorsch 4/Nov/2026, 6:26:19 pm (UTC)'!
disconnect

	self isDisconnected ifTrue: [^ self].
	webSocket ifNotNil: [
		webSocket close.
		webSocket := nil
	].
	peer ifNotNil: [
		peer session == self ifTrue: [
			peer session: nil
		]
	].
	self markAsDisconnected
	! !

!NexSession methodsFor: 'lifecycle' stamp: 'schorsch 9/Nov/2026, 8:48:26 am (UTC)'!
run

	webSocket run! !

!NexSession methodsFor: 'accessing' stamp: 'schorsch 4/Nov/2026, 5:55:30 pm (UTC)'!
peer
	"Answer the value of peer"

	^ peer! !

!NexSession methodsFor: 'accessing' stamp: 'schorsch 4/Nov/2026, 6:02:45 pm (UTC)'!
peer: aPeer
	"Set the value of peer"

	peer := aPeer! !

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

!NexSession methodsFor: 'private' stamp: 'schorsch 4/Nov/2026, 6:04:36 pm (UTC)'!
markAsConnected

	state := #connected! !

!NexSession methodsFor: 'private' stamp: 'schorsch 4/Nov/2026, 6:04:52 pm (UTC)'!
markAsDisconnected

	state := #disconnected! !

!NexSession methodsFor: 'testing' stamp: 'schorsch 4/Nov/2026, 6:00:33 pm (UTC)'!
isConnected

	^ state == #connected! !

!NexSession methodsFor: 'testing' stamp: 'schorsch 4/Nov/2026, 6:00:46 pm (UTC)'!
isDisconnected

	^ state == #disconnected! !

!NexSession methodsFor: 'events-triggering' stamp: 'schorsch 4/Nov/2026, 6:35:29 pm (UTC)'!
onClose: aBlock

	webSocket onClose: aBlock! !

!NexSession methodsFor: 'events-triggering' stamp: 'schorsch 4/Nov/2026, 6:35:39 pm (UTC)'!
onError: aBlock

	webSocket onError: aBlock! !

!NexSession methodsFor: 'events-triggering' stamp: 'schorsch 4/Nov/2026, 6:35:18 pm (UTC)'!
onMessage: aBlock

	webSocket onMessage: aBlock! !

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

!NexWebSocket methodsFor: 'sending' stamp: 'schorsch 4/Nov/2026, 6:33:28 pm (UTC)'!
send: aString

	webSocket send: aString! !

!NexWebSocket methodsFor: 'lifecycle' stamp: 'schorsch 4/Nov/2026, 6:24:21 pm (UTC)'!
close

	self isDisconnected ifTrue: [^ self].
	webSocket ifNotNil: [
		[ webSocket close ] on: Error do: [:ex | ].
		webSocket := nil
	].
	self markAsDisconnected! !

!NexWebSocket methodsFor: 'lifecycle' stamp: 'schorsch 9/Nov/2026, 8:47:07 am (UTC)'!
run

	webSocket run! !

!NexWebSocket methodsFor: 'initialization' stamp: 'schorsch 4/Nov/2026, 6:23:31 pm (UTC)'!
adopt: aWebSocket

	webSocket := aWebSocket.
	self markAsConnected! !

!NexWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 4/Nov/2026, 6:31:58 pm (UTC)'!
onClose: aBlock

	webSocket onClose: aBlock! !

!NexWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 9/Nov/2026, 6:06:49 pm (UTC)'!
onConnect: aBlock

	webSocket onConnect: aBlock! !

!NexWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 4/Nov/2026, 6:32:12 pm (UTC)'!
onError: aBlock

	webSocket onError: aBlock! !

!NexWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 4/Nov/2026, 6:31:03 pm (UTC)'!
onMessage: aBlock

	webSocket onMessage: aBlock! !

!NexBaseDelegate methodsFor: 'rpc methods' stamp: 'schorsch 9/Nov/2026, 12:28:30 pm (UTC)'!
echo: anObject

	^ anObject! !

!NexBaseDelegate methodsFor: 'rpc methods' stamp: 'schorsch 6/Nov/2026, 3:22:43 pm (UTC)'!
ping

	^ DateAndTime now asString! !

!NexBaseDelegate methodsFor: 'validation' stamp: 'schorsch 8/Nov/2026, 3:28:36 pm (UTC)'!
handlesMethod: aString

	Transcript show: 'NexBaseDelegate>>handlesMethod: - aString: ', aString; cr.

	^ #('system.ping' 'system.echo') includes: aString! !

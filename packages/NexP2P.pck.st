'From Cuis7.9 [latest update: #8340] on 8 November 2026 at 7:25:59 pm'!
'Description '!
!provides: 'NexP2P' '1.7.1'!
!requires: 'WebClient' '1.47.0' '1.*.*'!
!requires: 'JSON' '1.29.0' '1.*.*'!
SystemOrganization addCategory: #NexP2P!
SystemOrganization addCategory: #'NexP2P-Core'!
SystemOrganization addCategory: #'NexP2P-Delegate'!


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


!NexDispatcher methodsFor: 'dispatching' stamp: 'schorsch 8/Nov/2026, 3:17:45 pm (UTC)'!
dispatchRequest: aRequest
	| method params selector result |

	method := aRequest at: 'method' ifAbsent: [nil].
	params := aRequest at: 'params' ifAbsent: [nil].

	Transcript 
		show: 'NexDispatcher>>dispatching - method: ', method, ' params: ', params; cr.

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

	Transcript 
		show: 'NexDispatcher>>dispatching - result ', result; cr.

	^ Dictionary new
		at: 'jsonrpc' put: '2.0';
		at: 'result' put: result;
		at: 'id' put: (aRequest at: 'id' ifAbsent: [nil]);
		yourself! !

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

!NexNode methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:37:42 pm (UTC)'!
delegate
	"Answer the value of delegate"

	^ delegate! !

!NexNode methodsFor: 'accessing' stamp: 'schorsch 3/Nov/2026, 4:43:50 pm (UTC)'!
delegate: aDelegate
	"Set the value of delegate"

	delegate := aDelegate.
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

!NexNode methodsFor: 'connection' stamp: 'schorsch 8/Nov/2026, 3:25:50 pm (UTC)'!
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

		Transcript show: 'NexNode>>acceptWebSocket: - request: ', request; cr.

		response := dispatcher dispatchRequest: request.
		
		Transcript show: 'NexNode>>acceptWebSocket: - response: ', response; cr.
		
		response ifNotNil: [
			session send: (protocol encode: response)
		]
	].

	session onClose: [
		Transcript show: 'NexNode>>acceptWebSocket: - WebSocket geschlossen'; cr.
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

!NexNode methodsFor: 'lifecycle' stamp: 'schorsch 8/Nov/2026, 3:23:10 pm (UTC)'!
start

	state == #running ifTrue: [^ self].

	server := WebServer new.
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

!NexSession methodsFor: 'lifecycle' stamp: 'schorsch 8/Nov/2026, 3:33:41 pm (UTC)'!
adoptWebSocket: aWebSocket

self halt.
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

!NexSession methodsFor: 'lifecycle' stamp: 'schorsch 5/Nov/2026, 9:22:58 am (UTC)'!
run

	Transcript show: 'NexSession: run'; cr.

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

!NexWebSocket methodsFor: 'lifecycle' stamp: 'schorsch 8/Nov/2026, 6:19:08 pm (UTC)'!
run

	Transcript show: 'NexWebSocket: run'; cr.
	self halt.
	webSocket run! !

!NexWebSocket methodsFor: 'initialization' stamp: 'schorsch 4/Nov/2026, 6:23:31 pm (UTC)'!
adopt: aWebSocket

	webSocket := aWebSocket.
	self markAsConnected! !

!NexWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 4/Nov/2026, 6:31:58 pm (UTC)'!
onClose: aBlock

	webSocket onClose: aBlock! !

!NexWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 4/Nov/2026, 6:32:12 pm (UTC)'!
onError: aBlock

	webSocket onError: aBlock! !

!NexWebSocket methodsFor: 'events-triggering' stamp: 'schorsch 4/Nov/2026, 6:31:03 pm (UTC)'!
onMessage: aBlock

	webSocket onMessage: aBlock! !

!NexBaseDelegate methodsFor: 'rpc methods' stamp: 'schorsch 8/Nov/2026, 3:29:29 pm (UTC)'!
echo: anObject

	Transcript show: 'NexBaseDelegate>>echo: - anObject: ', anObject; cr.
	
	^ anObject! !

!NexBaseDelegate methodsFor: 'rpc methods' stamp: 'schorsch 6/Nov/2026, 3:22:43 pm (UTC)'!
ping

	^ DateAndTime now asString! !

!NexBaseDelegate methodsFor: 'validation' stamp: 'schorsch 8/Nov/2026, 3:28:36 pm (UTC)'!
handlesMethod: aString

	Transcript show: 'NexBaseDelegate>>handlesMethod: - aString: ', aString; cr.

	^ #('system.ping' 'system.echo') includes: aString! !

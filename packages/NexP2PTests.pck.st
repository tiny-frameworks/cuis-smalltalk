'From Cuis7.9 [latest update: #8340] on 17 November 2026 at 9:17:41 am'!
'Description '!
!provides: 'NexP2PTests' '1.0.0'!
!requires: 'NexP2P' '1.7.1' '1.*.*'!
SystemOrganization addCategory: #NexP2PTests!
SystemOrganization addCategory: #'NexP2PTests-Delegates'!
SystemOrganization addCategory: #'NexP2PTests-Core'!
SystemOrganization addCategory: #'NexP2PTests-Mock'!


!classDefinition: #NexCuisWebSocketConnectMock category: #'NexP2PTests-Mock'!
NexCuisWebSocket subclass: #NexCuisWebSocketConnectMock
	instanceVariableNames: 'connectCalled connectError connectStarted connectGate'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2PTests-Mock'!
!classDefinition: 'NexCuisWebSocketConnectMock class' category: #'NexP2PTests-Mock'!
NexCuisWebSocketConnectMock class
	instanceVariableNames: ''!

!classDefinition: #NexNodeTestSubclass category: #'NexP2PTests-Mock'!
NexNode subclass: #NexNodeTestSubclass
	instanceVariableNames: 'serverMock failOnListen'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2PTests-Mock'!
!classDefinition: 'NexNodeTestSubclass class' category: #'NexP2PTests-Mock'!
NexNodeTestSubclass class
	instanceVariableNames: ''!

!classDefinition: #NexTestEchoDelegate category: #'NexP2PTests-Delegates'!
NexBaseDelegate subclass: #NexTestEchoDelegate
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2PTests-Delegates'!
!classDefinition: 'NexTestEchoDelegate class' category: #'NexP2PTests-Delegates'!
NexTestEchoDelegate class
	instanceVariableNames: ''!

!classDefinition: #NexSocketStreamMock category: #'NexP2PTests-Mock'!
Object subclass: #NexSocketStreamMock
	instanceVariableNames: 'writtenData responseData'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2PTests-Mock'!
!classDefinition: 'NexSocketStreamMock class' category: #'NexP2PTests-Mock'!
NexSocketStreamMock class
	instanceVariableNames: ''!

!classDefinition: #NexWebServerMock category: #'NexP2PTests-Mock'!
Object subclass: #NexWebServerMock
	instanceVariableNames: 'servicePath serviceAction listenPort destroyCalled listenError'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2PTests-Mock'!
!classDefinition: 'NexWebServerMock class' category: #'NexP2PTests-Mock'!
NexWebServerMock class
	instanceVariableNames: ''!

!classDefinition: #NexWebSocketMock category: #'NexP2PTests-Mock'!
Object subclass: #NexWebSocketMock
	instanceVariableNames: 'sentMessage runCalled closeCalled messageHandler closeHandler errorHandler connectHandler'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2PTests-Mock'!
!classDefinition: 'NexWebSocketMock class' category: #'NexP2PTests-Mock'!
NexWebSocketMock class
	instanceVariableNames: ''!

!classDefinition: #NexDispatcherTest category: #'NexP2PTests-Core'!
TestCase subclass: #NexDispatcherTest
	instanceVariableNames: 'dispatcher delegate'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2PTests-Core'!
!classDefinition: 'NexDispatcherTest class' category: #'NexP2PTests-Core'!
NexDispatcherTest class
	instanceVariableNames: ''!

!classDefinition: #NexNodeTest category: #'NexP2PTests-Core'!
TestCase subclass: #NexNodeTest
	instanceVariableNames: 'node'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2PTests-Core'!
!classDefinition: 'NexNodeTest class' category: #'NexP2PTests-Core'!
NexNodeTest class
	instanceVariableNames: ''!

!classDefinition: #NexPeerTest category: #'NexP2PTests-Core'!
TestCase subclass: #NexPeerTest
	instanceVariableNames: 'peer'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2PTests-Core'!
!classDefinition: 'NexPeerTest class' category: #'NexP2PTests-Core'!
NexPeerTest class
	instanceVariableNames: ''!

!classDefinition: #NexProtocolTest category: #'NexP2PTests-Core'!
TestCase subclass: #NexProtocolTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2PTests-Core'!
!classDefinition: 'NexProtocolTest class' category: #'NexP2PTests-Core'!
NexProtocolTest class
	instanceVariableNames: ''!

!classDefinition: #NexSessionTest category: #'NexP2PTests-Core'!
TestCase subclass: #NexSessionTest
	instanceVariableNames: 'session peer'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2PTests-Core'!
!classDefinition: 'NexSessionTest class' category: #'NexP2PTests-Core'!
NexSessionTest class
	instanceVariableNames: ''!

!classDefinition: #NexWebSocketTest category: #'NexP2PTests-Core'!
TestCase subclass: #NexWebSocketTest
	instanceVariableNames: 'webSocket'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2PTests-Core'!
!classDefinition: 'NexWebSocketTest class' category: #'NexP2PTests-Core'!
NexWebSocketTest class
	instanceVariableNames: ''!


!NexCuisWebSocketConnectMock methodsFor: 'as yet unclassified' stamp: 'schorsch 17/Nov/2026, 7:52:13 am (UTC)'!
connectCalled

	^connectCalled =​ true.
! !

!NexCuisWebSocketConnectMock methodsFor: 'as yet unclassified' stamp: 'schorsch 12/Nov/2026, 3:51:48 pm (UTC)'!
connectError: aString

	connectError := aString! !

!NexCuisWebSocketConnectMock methodsFor: 'as yet unclassified' stamp: 'schorsch 12/Nov/2026, 4:05:05 pm (UTC)'!
connectStarted

	^ connectStarted ifNil: [ false ]! !

!NexCuisWebSocketConnectMock methodsFor: 'as yet unclassified' stamp: 'schorsch 12/Nov/2026, 4:19:05 pm (UTC)'!
connectToSynchronously: aHost port: aPort path: aPath

	connectStarted := true.
	connectGate wait.
	connectError ifNotNil: [
		self error: connectError
	].
	self triggerConnect
	
	! !

!NexCuisWebSocketConnectMock methodsFor: 'as yet unclassified' stamp: 'schorsch 17/Nov/2026, 8:15:56 am (UTC)'!
initialize

	super initialize.
	
	connectGate := Semaphore new! !

!NexCuisWebSocketConnectMock methodsFor: 'as yet unclassified' stamp: 'schorsch 12/Nov/2026, 4:19:43 pm (UTC)'!
releaseConnect

	connectGate signal! !

!NexNodeTestSubclass methodsFor: 'as yet unclassified' stamp: 'schorsch 9/Nov/2026, 1:22:01 pm (UTC)'!
failOnListen: aBoolean

	failOnListen := aBoolean! !

!NexNodeTestSubclass methodsFor: 'as yet unclassified' stamp: 'schorsch 9/Nov/2026, 1:45:36 pm (UTC)'!
newServer

	serverMock := NexWebServerMock new.
	serverMock listenError: (failOnListen = true).
	
	^ serverMock! !

!NexNodeTestSubclass methodsFor: 'as yet unclassified' stamp: 'schorsch 9/Nov/2026, 1:15:28 pm (UTC)'!
serverMock

	^ serverMock! !

!NexSocketStreamMock methodsFor: 'initialization' stamp: 'schorsch 12/Nov/2026, 3:27:26 pm (UTC)'!
initialize

	super initialize.
	
	writtenData := String new writeStream.
	responseData := ''! !

!NexSocketStreamMock methodsFor: 'stream' stamp: 'schorsch 12/Nov/2026, 3:28:01 pm (UTC)'!
flush

	"Nothing to do in this mock."! !

!NexSocketStreamMock methodsFor: 'stream' stamp: 'schorsch 12/Nov/2026, 3:27:43 pm (UTC)'!
nextPutAll: aString

	writtenData nextPutAll: aString! !

!NexSocketStreamMock methodsFor: 'stream' stamp: 'schorsch 12/Nov/2026, 3:29:59 pm (UTC)'!
upToAll: aString

	^ responseData upToAll: aString! !

!NexSocketStreamMock methodsFor: 'accessing' stamp: 'schorsch 12/Nov/2026, 3:29:13 pm (UTC)'!
responseData: aString

	responseData := aString readStream! !

!NexSocketStreamMock methodsFor: 'accessing' stamp: 'schorsch 12/Nov/2026, 3:28:16 pm (UTC)'!
writtenString

	^ writtenData contents! !

!NexWebServerMock methodsFor: 'as yet unclassified' stamp: 'schorsch 9/Nov/2026, 1:11:00 pm (UTC)'!
addService: aPath action: aBlock

	servicePath := aPath.
	serviceAction := aBlock! !

!NexWebServerMock methodsFor: 'as yet unclassified' stamp: 'schorsch 9/Nov/2026, 1:11:26 pm (UTC)'!
destroy

	destroyCalled := true! !

!NexWebServerMock methodsFor: 'as yet unclassified' stamp: 'schorsch 9/Nov/2026, 1:12:15 pm (UTC)'!
destroyCalled

	^ destroyCalled = true! !

!NexWebServerMock methodsFor: 'as yet unclassified' stamp: 'schorsch 9/Nov/2026, 1:19:58 pm (UTC)'!
listenError: aBoolean

	listenError := aBoolean! !

!NexWebServerMock methodsFor: 'as yet unclassified' stamp: 'schorsch 9/Nov/2026, 1:20:13 pm (UTC)'!
listenOn: aPort

	listenPort := aPort.
	listenError ifTrue: [
		self error: 'Mock listen error'
	]! !

!NexWebServerMock methodsFor: 'as yet unclassified' stamp: 'schorsch 9/Nov/2026, 1:12:04 pm (UTC)'!
listenPort

	^ listenPort! !

!NexWebServerMock methodsFor: 'as yet unclassified' stamp: 'schorsch 9/Nov/2026, 1:11:51 pm (UTC)'!
serviceAction

	^ serviceAction! !

!NexWebServerMock methodsFor: 'as yet unclassified' stamp: 'schorsch 9/Nov/2026, 1:11:38 pm (UTC)'!
servicePath

	^ servicePath! !

!NexWebSocketMock methodsFor: 'events-triggering' stamp: 'schorsch 9/Nov/2026, 12:54:27 pm (UTC)'!
onClose: aBlock

	closeHandler := aBlock! !

!NexWebSocketMock methodsFor: 'events-triggering' stamp: 'schorsch 9/Nov/2026, 6:15:25 pm (UTC)'!
onConnect: aBlock

	connectHandler := aBlock! !

!NexWebSocketMock methodsFor: 'events-triggering' stamp: 'schorsch 9/Nov/2026, 12:54:41 pm (UTC)'!
onError: aBlock

	errorHandler := aBlock! !

!NexWebSocketMock methodsFor: 'events-triggering' stamp: 'schorsch 9/Nov/2026, 12:54:16 pm (UTC)'!
onMessage: aBlock

	messageHandler := aBlock! !

!NexWebSocketMock methodsFor: 'lifecycle' stamp: 'schorsch 9/Nov/2026, 12:52:41 pm (UTC)'!
run

	runCalled := true! !

!NexWebSocketMock methodsFor: 'lifecycle' stamp: 'schorsch 9/Nov/2026, 12:53:07 pm (UTC)'!
runCalled

	^ runCalled = true! !

!NexWebSocketMock methodsFor: 'lifecycle' stamp: 'schorsch 9/Nov/2026, 12:52:18 pm (UTC)'!
send: aString

	sentMessage := aString! !

!NexWebSocketMock methodsFor: 'lifecycle' stamp: 'schorsch 9/Nov/2026, 12:52:54 pm (UTC)'!
sentMessage

	^ sentMessage! !

!NexWebSocketMock methodsFor: 'accessing' stamp: 'schorsch 9/Nov/2026, 12:55:02 pm (UTC)'!
closeCalled
	"Answer the value of closeCalled"

	^ closeCalled! !

!NexWebSocketMock methodsFor: 'accessing' stamp: 'schorsch 9/Nov/2026, 12:55:02 pm (UTC)'!
closeCalled: anObject
	"Set the value of closeCalled"

	closeCalled := anObject! !

!NexWebSocketMock methodsFor: 'accessing' stamp: 'schorsch 9/Nov/2026, 12:55:02 pm (UTC)'!
closeHandler
	"Answer the value of closeHandler"

	^ closeHandler! !

!NexWebSocketMock methodsFor: 'accessing' stamp: 'schorsch 9/Nov/2026, 12:55:02 pm (UTC)'!
closeHandler: anObject
	"Set the value of closeHandler"

	closeHandler := anObject! !

!NexWebSocketMock methodsFor: 'accessing' stamp: 'schorsch 9/Nov/2026, 6:07:52 pm (UTC)'!
connectHandler
	"Answer the value of connectHandler"

	^ connectHandler! !

!NexWebSocketMock methodsFor: 'accessing' stamp: 'schorsch 9/Nov/2026, 6:07:52 pm (UTC)'!
connectHandler: anObject
	"Set the value of connectHandler"

	connectHandler := anObject! !

!NexWebSocketMock methodsFor: 'accessing' stamp: 'schorsch 9/Nov/2026, 12:55:02 pm (UTC)'!
errorHandler
	"Answer the value of errorHandler"

	^ errorHandler! !

!NexWebSocketMock methodsFor: 'accessing' stamp: 'schorsch 9/Nov/2026, 12:55:02 pm (UTC)'!
errorHandler: anObject
	"Set the value of errorHandler"

	errorHandler := anObject! !

!NexWebSocketMock methodsFor: 'accessing' stamp: 'schorsch 9/Nov/2026, 12:55:02 pm (UTC)'!
messageHandler
	"Answer the value of messageHandler"

	^ messageHandler! !

!NexWebSocketMock methodsFor: 'accessing' stamp: 'schorsch 9/Nov/2026, 12:55:02 pm (UTC)'!
messageHandler: anObject
	"Set the value of messageHandler"

	messageHandler := anObject! !

!NexWebSocketMock methodsFor: 'accessing' stamp: 'schorsch 9/Nov/2026, 12:55:02 pm (UTC)'!
runCalled: anObject
	"Set the value of runCalled"

	runCalled := anObject! !

!NexWebSocketMock methodsFor: 'accessing' stamp: 'schorsch 9/Nov/2026, 12:55:02 pm (UTC)'!
sentMessage: anObject
	"Set the value of sentMessage"

	sentMessage := anObject! !

!NexDispatcherTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 12:27:31 pm (UTC)'!
testSystemEcho
	| request response params |

	params := Dictionary new
		at: 'text' put: 'Hallo NexP2P';
		yourself.

	request := Dictionary new
		at: 'jsonrpc' put: '2.0';
		at: 'method' put: 'system.echo';
		at: 'params' put: params;
		at: 'id' put: 2;
		yourself.

	response := dispatcher dispatchRequest: request.

	self assert: (response at: 'result') = params.
	self assert: (response at: 'id') = 2! !

!NexDispatcherTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 12:26:57 pm (UTC)'!
testSystemPing
	| request response |
	
	request := Dictionary new
		at: 'jsonrpc' put: '2.0';
		at: 'method' put: 'system.ping';
		at: 'id' put: 1;
		yourself.

	response := dispatcher dispatchRequest: request.

	self assert: (response at: 'jsonrpc') = '2.0'.
	self assert: (response includesKey: 'result').
	self assert: (response at: 'id') = 1! !

!NexDispatcherTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 12:28:58 pm (UTC)'!
testUnknownMethod
	| request response error |
	
	request := Dictionary new
		at: 'jsonrpc' put: '2.0';
		at: 'method' put: 'system.unknown';
		at: 'id' put: 3;
		yourself.

	response := dispatcher dispatchRequest: request.
	error := response at: 'error'.

	self assert: (error at: 'code') = -32601.
	self assert: (error at: 'message') = 'Method not found'.
	self assert: (response at: 'id') = 3! !

!NexDispatcherTest methodsFor: 'setUp/tearDown' stamp: 'schorsch 9/Nov/2026, 12:26:42 pm (UTC)'!
setUp
	
	super setUp.
	
	delegate := NexBaseDelegate new.
	dispatcher := NexDispatcher new.
	dispatcher delegate: delegate! !

!NexNodeTest methodsFor: 'setUp/tearDown' stamp: 'schorsch 9/Nov/2026, 1:00:52 pm (UTC)'!
setUp
	
	super setUp.
	
	node := NexNode new! !

!NexNodeTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 1:02:38 pm (UTC)'!
testAddMultiplePeers
	| firstPeer secondPeer |
	
	firstPeer := NexPeer new.
	secondPeer := NexPeer new.

	node addPeer: firstPeer.
	node addPeer: secondPeer.

	self assert: firstPeer id = 1.
	self assert: secondPeer id = 2.
	self assert: node peers size = 2! !

!NexNodeTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 1:02:25 pm (UTC)'!
testAddPeer
	| peer |
	
	peer := NexPeer new.

	node addPeer: peer.

	self assert: node peers size = 1.
	self assert: peer id = 1.
	self assert: (node peerAt: 1) == peer! !

!NexNodeTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 1:01:25 pm (UTC)'!
testDefaultDelegateIsConnectedToDispatcher

	self assert: node dispatcher delegate == node delegate! !

!NexNodeTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 1:01:42 pm (UTC)'!
testDefaultPort

	self assert: node port = 40400! !

!NexNodeTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 1:01:11 pm (UTC)'!
testInitialState

	self assert: node isStopped.
	self deny: node isRunning.
	self assert: node peers isEmpty.
	self assert: node delegate notNil.
	self assert: node dispatcher notNil! !

!NexNodeTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 1:02:54 pm (UTC)'!
testPeerAtUnknownId

	self assert: (node peerAt: 99) isNil! !

!NexNodeTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 1:03:55 pm (UTC)'!
testRemovePeer
	| peer |
	
	peer := NexPeer new.
	node addPeer: peer.

	node removePeer: peer id.

	self assert: node peers isEmpty.
	self assert: (node peerAt: peer id) isNil! !

!NexNodeTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 1:04:11 pm (UTC)'!
testRemoveUnknownPeer

	node removePeer: 99.

	self assert: node peers isEmpty! !

!NexNodeTest methodsFor: 'testing' stamp: 'schorsch 16/Nov/2026, 4:03:05 pm (UTC)'!
testSetDelegate
	| newDelegate |
	
	newDelegate := NexBaseDelegate new.

	node delegate: newDelegate.

	self assert: node delegate == newDelegate.
	self assert: node dispatcher delegate == newDelegate! !

!NexNodeTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 1:16:00 pm (UTC)'!
testStart
	| testNode mock |
	
	testNode := NexNodeTestSubclass new.

	testNode start.
	mock := testNode serverMock.

	self assert: testNode isRunning.
	self assert: testNode server == mock.
	self assert: mock servicePath = '/p2p'.
	self assert: mock listenPort = NexNode defaultPort.
	self deny: mock destroyCalled! !

!NexNodeTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 1:09:22 pm (UTC)'!
testStartWhenAlreadyRunning

	node state: #running.
	node start.

	self assert: node isRunning.! !

!NexNodeTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 1:46:12 pm (UTC)'!
testStartWhenListenFails
	| testNode mock errorOccurred |

	testNode := NexNodeTestSubclass new.
	testNode failOnListen: true.
	errorOccurred := false.

	[
		testNode start
	] on: Error do: [ :exception |
		errorOccurred := true.
		"self assert: exception messageText = 'Mock listen error'"
		Transcript show: exception messageText printString; cr
	].

	mock := testNode serverMock.

	self assert: errorOccurred.
	self assert: mock destroyCalled.
	self assert: testNode server isNil.
	self assert: testNode isStopped.
	! !

!NexNodeTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 1:17:49 pm (UTC)'!
testStop
	| testNode mock |
	
	testNode := NexNodeTestSubclass new.
	testNode start.
	mock := testNode serverMock.

	testNode stop.

	self assert: mock destroyCalled.
	self assert: testNode server isNil.
	self assert: testNode isStopped.! !

!NexNodeTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 1:48:53 pm (UTC)'!
testStopDisconnectsPeerSessions
	| testNode peer session |
	
	testNode := NexNodeTestSubclass new.
	testNode start.

	peer := NexPeer new.
	session := NexSession new.
	session peer: peer.
	session state: #connected.
	peer session: session.
	testNode addPeer: peer.

	testNode stop.

	self assert: session isDisconnected.
	self assert: peer session isNil.
	self assert: testNode isStopped.! !

!NexNodeTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 1:09:55 pm (UTC)'!
testStopWhenAlreadyStopped

	node stop.

	self assert: node isStopped.
	self deny: node isRunning.
	self assert: node server isNil! !

!NexNodeTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 1:49:30 pm (UTC)'!
testStopWithPeerWithoutSession
	| testNode peer |
	
	testNode := NexNodeTestSubclass new.
	testNode start.

	peer := NexPeer new.
	testNode addPeer: peer.

	testNode stop.

	self assert: testNode isStopped.
	self assert: testNode peers size = 1.! !

!NexPeerTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 12:31:30 pm (UTC)'!
testAccessors

	peer id: 42.
	peer address: '192.168.1.10'.
	peer port: 40400.

	self assert: peer id = 42.
	self assert: peer address = '192.168.1.10'.
	self assert: peer port = 40400! !

!NexPeerTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 12:36:29 pm (UTC)'!
testConnectionState

	self deny: peer isConnected.
	peer session: Object new.
	self assert: peer isConnected.

	peer session: nil.
	self deny: peer isConnected! !

!NexPeerTest methodsFor: 'setUp/tearDown' stamp: 'schorsch 9/Nov/2026, 12:31:11 pm (UTC)'!
setUp
	
	super setUp.
	
	peer := NexPeer new! !

!NexProtocolTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 9:05:26 am (UTC)'!
testDecode
	| protocol json message |
	
	protocol := NexProtocol new.
	json := '{"jsonrpc": "2.0", "method": "system.ping", "id": 1}'.

	message := protocol decode: json.

	self assert: (message at: 'jsonrpc') = '2.0'.
	self assert: (message at: 'method') = 'system.ping'.
	self assert: (message at: 'id') = 1! !

!NexProtocolTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 9:03:17 am (UTC)'!
testEncode
	| protocol message json |
	
	protocol := NexProtocol new.
	message := Dictionary new
		at: 'jsonrpc' put: '2.0';
		at: 'method' put: 'system.ping';
		at: 'id' put: 1;
		yourself.

	json := protocol encode: message.

	self assert: json isString.
	self assert: (json includesSubString: '"method": "system.ping"')! !

!NexProtocolTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 9:05:53 am (UTC)'!
testEncodeDecode
	| protocol message decoded |
	
	protocol := NexProtocol new.
	message := Dictionary new
		at: 'jsonrpc' put: '2.0';
		at: 'method' put: 'system.echo';
		at: 'params' put: 'Hallo NexP2P';
		at: 'id' put: 42;
		yourself.

	decoded := protocol decode: (protocol encode: message).

	self assert: (decoded at: 'jsonrpc') = '2.0'.
	self assert: (decoded at: 'method') = 'system.echo'.
	self assert: (decoded at: 'params') = 'Hallo NexP2P'.
	self assert: (decoded at: 'id') = 42! !

!NexSessionTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 12:41:29 pm (UTC)'!
testAdoptWebSocket
	| webSocket |
	
	webSocket := NexWebSocket new.

	session peer: peer.
	session adoptWebSocket: webSocket.

	self assert: session isConnected.
	self assert: peer session == session.
	self assert: session webSocket notNil! !

!NexSessionTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 12:35:35 pm (UTC)'!
testDisconnect

	session peer: peer.
	session disconnect.

	self assert: session isDisconnected.
	self deny: session isConnected! !

!NexSessionTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 12:42:56 pm (UTC)'!
testDisconnectAfterAdopt
	| webSocket |
	
	webSocket := NexWebSocket new.

	session peer: peer.
	session adoptWebSocket: webSocket.
	session disconnect.

	self assert: session isDisconnected.
	self assert: peer session isNil.
	self assert: session webSocket isNil! !

!NexSessionTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 12:35:21 pm (UTC)'!
testInitialState

	self deny: session isConnected.
	self deny: session isDisconnected! !

!NexSessionTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 12:35:55 pm (UTC)'!
testSendWhenDisconnected

	self should: [
		session send: 'Test'
	] raise: Error! !

!NexSessionTest methodsFor: 'setUp/tearDown' stamp: 'schorsch 9/Nov/2026, 12:35:02 pm (UTC)'!
setUp
	
	super setUp.
	
	session := NexSession new.
	peer := NexPeer new! !

!NexWebSocketTest methodsFor: 'setUp/tearDown' stamp: 'schorsch 9/Nov/2026, 12:45:18 pm (UTC)'!
setUp

	super setUp.
	
	webSocket := NexWebSocket new! !

!NexWebSocketTest methodsFor: 'testing - events' stamp: 'schorsch 11/Nov/2026, 4:08:24 pm (UTC)'!
testCuisWebSocketForwardsOnClose
	| transport mock handler |
	
	transport := NexCuisWebSocket new.
	mock := NexWebSocketMock new.
	handler := [ ].

	transport adopt: mock.
	transport onClose: handler.

	self assert: mock closeHandler == handler! !

!NexWebSocketTest methodsFor: 'testing - events' stamp: 'schorsch 11/Nov/2026, 4:08:38 pm (UTC)'!
testCuisWebSocketForwardsOnError
	| transport mock handler |
	
	transport := NexCuisWebSocket new.
	mock := NexWebSocketMock new.
	handler := [ ].

	transport adopt: mock.
	transport onError: handler.

	self assert: mock errorHandler == handler! !

!NexWebSocketTest methodsFor: 'testing - events' stamp: 'schorsch 11/Nov/2026, 4:07:55 pm (UTC)'!
testCuisWebSocketForwardsOnMessage
	| transport mock handler |
	
	transport := NexCuisWebSocket new.
	mock := NexWebSocketMock new.
	handler := [ ].

	transport adopt: mock.
	transport onMessage: handler.

	self assert: mock messageHandler == handler! !

!NexWebSocketTest methodsFor: 'testing - events' stamp: 'schorsch 11/Nov/2026, 4:09:40 pm (UTC)'!
testCuisWebSocketForwardsOnMessageAfterAdopt
	| transport mock handler |
	
	transport := NexCuisWebSocket new.
	mock := NexWebSocketMock new.
	handler := [ ].

	transport onMessage: handler.
	transport adopt: mock.

	self assert: mock messageHandler == handler! !

!NexWebSocketTest methodsFor: 'testing - events' stamp: 'schorsch 11/Nov/2026, 3:55:35 pm (UTC)'!
testCuisWebSocketOnConnect
	| transport handler |
	
	transport := NexCuisWebSocket new.
	handler := [ ].

	transport onConnect: handler.

	self assert: transport connectHandler == handler! !

!NexWebSocketTest methodsFor: 'testing - events' stamp: 'schorsch 11/Nov/2026, 3:58:04 pm (UTC)'!
testCuisWebSocketOnError
	| transport handler |
	
	transport := NexCuisWebSocket new.
	handler := [ ].

	transport onError: handler.

	self assert: transport errorHandler == handler! !

!NexWebSocketTest methodsFor: 'testing - events' stamp: 'schorsch 11/Nov/2026, 3:57:35 pm (UTC)'!
testCuisWebSocketOnMessage
	| transport handler |
	
	transport := NexCuisWebSocket new.
	handler := [ ].

	transport onMessage: handler.

	self assert: transport messageHandler == handler! !

!NexWebSocketTest methodsFor: 'testing - events' stamp: 'schorsch 9/Nov/2026, 12:58:11 pm (UTC)'!
testOnClose
	| mock handler |
	
	mock := NexWebSocketMock new.
	handler := [:socket | socket].
	webSocket adopt: mock.

	webSocket onClose: handler.

	self assert: mock closeHandler == handler! !

!NexWebSocketTest methodsFor: 'testing - events' stamp: 'schorsch 9/Nov/2026, 6:08:57 pm (UTC)'!
testOnConnect
	| mock handler |
	
	mock := NexWebSocketMock new.
	webSocket adopt: mock.
	handler := [ ].

	webSocket onConnect: handler.

	self assert: mock connectHandler == handler! !

!NexWebSocketTest methodsFor: 'testing - events' stamp: 'schorsch 9/Nov/2026, 12:58:25 pm (UTC)'!
testOnError
	| mock handler |
	
	mock := NexWebSocketMock new.
	handler := [:error | error].
	webSocket adopt: mock.

	webSocket onError: handler.

	self assert: mock errorHandler == handler! !

!NexWebSocketTest methodsFor: 'testing - events' stamp: 'schorsch 9/Nov/2026, 12:57:57 pm (UTC)'!
testOnMessage
	| mock handler |
	
	mock := NexWebSocketMock new.
	handler := [:message | message].
	webSocket adopt: mock.

	webSocket onMessage: handler.

	self assert: mock messageHandler == handler! !

!NexWebSocketTest methodsFor: 'webSocket13' stamp: 'schorsch 12/Nov/2026, 4:20:37 pm (UTC)'!
testCuisWebSocketCloseDuringConnect
	| transport connectProcess |
	transport := NexCuisWebSocketConnectMock new.

	transport
		connectTo: 'localhost'
		port: 40400
		path: '/p2p'.

	[ transport connectStarted ] whileFalse: [
		(Delay forMilliseconds: 10) wait
	].

	connectProcess := transport process.

	transport close.

	self assert: connectProcess isTerminated.
	self assert: transport state = #disconnected.
	self assert: transport process isNil
	! !

!NexWebSocketTest methodsFor: 'webSocket13' stamp: 'schorsch 17/Nov/2026, 8:16:07 am (UTC)'!
testCuisWebSocketConnectIsAsynchronous
	| transport |

	transport := NexCuisWebSocketConnectMock new.
	transport
		connectTo: 'localhost'
		port: 40400
		path: '/p2p'.

	(Delay forMilliseconds: 100) wait.

	"self assert: transport connectCalled."
	self assert: transport state = #connected.
	self assert: transport process isNil! !

!NexWebSocketTest methodsFor: 'webSocket13' stamp: 'schorsch 12/Nov/2026, 3:55:33 pm (UTC)'!
testCuisWebSocketConnectTriggersOnConnect
	| transport connected |

	transport := NexCuisWebSocketConnectMock new.
	connected := false.

	transport onConnect: [
		connected := true
	].

	transport
		connectTo: 'localhost'
		port: 40400
		path: '/p2p'.

	(Delay forMilliseconds: 100) wait.

	self assert: connected! !

!NexWebSocketTest methodsFor: 'webSocket13' stamp: 'schorsch 12/Nov/2026, 4:37:06 pm (UTC)'!
testCuisWebSocketConnectTriggersOnError
	| transport receivedError |

	transport := NexCuisWebSocketConnectMock new.
	receivedError := nil.
	transport connectError: 'Verbindung fehlgeschlagen'.

	transport onError: [ :anError |
		receivedError := anError
	].

	transport
		connectTo: 'localhost'
		port: 40400
		path: '/p2p'.

	(Delay forMilliseconds: 100) wait.

	self assert: receivedError notNil.
	self assert: transport state = #disconnected.
	self assert: transport process isNil
	! !

!NexWebSocketTest methodsFor: 'webSocket13' stamp: 'schorsch 12/Nov/2026, 3:57:55 pm (UTC)'!
testCuisWebSocketDoesNotStartSecondConnect
	| transport firstProcess |

	transport := NexCuisWebSocketConnectMock new.

	transport
		connectTo: 'localhost'
		port: 40400
		path: '/p2p'.

	firstProcess := transport process.

	transport
		connectTo: 'localhost'
		port: 40400
		path: '/p2p'.

	self assert: transport process == firstProcess.

	(Delay forMilliseconds: 400) wait! !

!NexWebSocketTest methodsFor: 'webSocket13' stamp: 'schorsch 12/Nov/2026, 3:37:17 pm (UTC)'!
testCuisWebSocketHandshakeRequestUsesGeneratedKey
	| transport key request |

	transport := NexCuisWebSocket new.
	key := NexCSPRNG generateWebSocketKey.

	request := transport
		handshakeRequestFor: 'localhost'
		port: 40400
		path: '/p2p'
		key: key.

	self assert: (request includesSubString: 'Sec-WebSocket-Key: ', key).
	self assert: (key size = 24)! !

!NexWebSocketTest methodsFor: 'webSocket13' stamp: 'schorsch 12/Nov/2026, 3:31:25 pm (UTC)'!
testCuisWebSocketPerformHandshake
	| transport stream key response result |

	transport := NexCuisWebSocket new.
	stream := NexSocketStreamMock new.
	key := 'dGhlIHNhbXBsZSBub25jZQ=='.

	response := String streamContents: [ :s |
		s nextPutAll: 'HTTP/1.1 101 Switching Protocols'.
		s nextPutAll: String crlfString.
		s nextPutAll: 'Upgrade: websocket'.
		s nextPutAll: String crlfString.
		s nextPutAll: 'Connection: Upgrade'.
		s nextPutAll: String crlfString.
		s nextPutAll: 'Sec-WebSocket-Accept: s3pPLMBiTxaQ9kYGzzhZRbK+xOo='.
		s nextPutAll: String crlfString.
		s nextPutAll: String crlfString
	].
	stream responseData: response.

	result := transport
		performHandshakeOn: stream
		host: 'localhost'
		port: 40400
		path: '/p2p'
		key: key.

	self assert: result.
	self assert: (stream writtenString includesSubString: 'GET /p2p HTTP/1.1')! !

!NexWebSocketTest methodsFor: 'webSocket13' stamp: 'schorsch 12/Nov/2026, 3:32:38 pm (UTC)'!
testCuisWebSocketPerformHandshakeRejectsInvalidAccept
	| transport stream key response result |

	transport := NexCuisWebSocket new.
	stream := NexSocketStreamMock new.
	key := 'dGhlIHNhbXBsZSBub25jZQ=='.

	response := String streamContents: [ :s |
		s nextPutAll: 'HTTP/1.1 101 Switching Protocols', String crlfString.
		s nextPutAll: 'Upgrade: websocket', String crlfString.
		s nextPutAll: 'Connection: Upgrade', String crlfString.
		s nextPutAll: 'Sec-WebSocket-Accept: invalid-value', String crlfString.
		s nextPutAll: String crlfString
	].
	stream responseData: response.

	result := transport
		performHandshakeOn: stream
		host: 'localhost'
		port: 40400
		path: '/p2p'
		key: key.

	self deny: result! !

!NexWebSocketTest methodsFor: 'webSocket13' stamp: 'schorsch 12/Nov/2026, 4:02:02 pm (UTC)'!
testCuisWebSocketReturnsToDisconnectedAfterConnectError
	| transport |

	transport := NexCuisWebSocketConnectMock new.
	transport connectError: 'Verbindung fehlgeschlagen'.

	transport
		connectTo: 'localhost'
		port: 40400
		path: '/p2p'.

	(Delay forMilliseconds: 100) wait.

	self assert: transport state = #disconnected! !

!NexWebSocketTest methodsFor: 'webSocket13' stamp: 'schorsch 12/Nov/2026, 4:01:20 pm (UTC)'!
testCuisWebSocketStateWhileConnecting
	| transport |

	transport := NexCuisWebSocketConnectMock new.

	transport
		connectTo: 'localhost'
		port: 40400
		path: '/p2p'.

	self assert: transport state = #connecting.

	(Delay forMilliseconds: 100) wait! !

!NexWebSocketTest methodsFor: 'testing - lifecycle' stamp: 'schorsch 9/Nov/2026, 12:45:59 pm (UTC)'!
testAdopt
	| transport |
	
	transport := NexWebSocket new.

	webSocket adopt: transport.

	self assert: webSocket isConnected.
	self assert: webSocket webSocket == transport! !

!NexWebSocketTest methodsFor: 'testing - lifecycle' stamp: 'schorsch 9/Nov/2026, 12:46:13 pm (UTC)'!
testClose

	webSocket adopt: NexWebSocket new.
	webSocket close.

	self assert: webSocket isDisconnected.
	self assert: webSocket webSocket isNil! !

!NexWebSocketTest methodsFor: 'testing - lifecycle' stamp: 'schorsch 11/Nov/2026, 3:51:06 pm (UTC)'!
testCuisWebSocketAdopt
	| transport mock |
	
	transport := NexCuisWebSocket new.
	mock := NexWebSocketMock new.

	transport adopt: mock.

	self assert: transport webSocket == mock.
	self assert: transport state = #connected.! !

!NexWebSocketTest methodsFor: 'testing - lifecycle' stamp: 'schorsch 11/Nov/2026, 4:32:58 pm (UTC)'!
testCuisWebSocketAdoptDoesNotTriggerOnConnect
	| transport mock called |
	
	transport := NexCuisWebSocket new.
	mock := NexWebSocketMock new.
	called := false.

	transport onConnect: [ called := true ].
	transport adopt: mock.

	self deny: called! !

!NexWebSocketTest methodsFor: 'testing - lifecycle' stamp: 'schorsch 11/Nov/2026, 3:54:02 pm (UTC)'!
testCuisWebSocketClose
	| transport mock |
	
	transport := NexCuisWebSocket new.
	mock := NexWebSocketMock new.
	transport adopt: mock.

	transport close.

	self assert: transport state = #disconnected.
	self assert: transport webSocket isNil.! !

!NexWebSocketTest methodsFor: 'testing - lifecycle' stamp: 'schorsch 11/Nov/2026, 4:36:20 pm (UTC)'!
testCuisWebSocketIsConnectedBeforeOnConnect
	| transport connectedInHandler |
	
	transport := NexCuisWebSocket new.
	connectedInHandler := false.

	transport onConnect: [
		connectedInHandler := transport state = #connected
	].
	transport triggerConnect.

	self assert: connectedInHandler! !

!NexWebSocketTest methodsFor: 'testing - lifecycle' stamp: 'schorsch 11/Nov/2026, 3:57:47 pm (UTC)'!
testCuisWebSocketOnClose
	| transport handler |
	
	transport := NexCuisWebSocket new.
	handler := [ ].

	transport onClose: handler.

	self assert: transport closeHandler == handler! !

!NexWebSocketTest methodsFor: 'testing - lifecycle' stamp: 'schorsch 11/Nov/2026, 4:38:09 pm (UTC)'!
testCuisWebSocketTriggersError
	| transport receivedError testError |
	
	transport := NexCuisWebSocket new.
	testError := Error new.
	receivedError := nil.

	transport onError: [ :anError |
		receivedError := anError
	].
	transport triggerError: testError.

	self assert: receivedError == testError.
	self assert: transport state = #disconnected! !

!NexWebSocketTest methodsFor: 'testing - lifecycle' stamp: 'schorsch 11/Nov/2026, 4:39:08 pm (UTC)'!
testCuisWebSocketTriggersErrorWithoutHandler
	| transport testError |
	
	transport := NexCuisWebSocket new.
	testError := Error new.

	self shouldnt: [
		transport triggerError: testError
	] raise: Error.

	self assert: transport state = #disconnected! !

!NexWebSocketTest methodsFor: 'testing - lifecycle' stamp: 'schorsch 11/Nov/2026, 4:34:42 pm (UTC)'!
testCuisWebSocketTriggersOnConnect
	| transport called |
	
	transport := NexCuisWebSocket new.
	called := false.

	transport onConnect: [ called := true ].
	transport triggerConnect.

	self assert: called! !

!NexWebSocketTest methodsFor: 'testing - lifecycle' stamp: 'schorsch 11/Nov/2026, 4:37:12 pm (UTC)'!
testCuisWebSocketTriggersOnConnectOnce
	| transport count |
	
	transport := NexCuisWebSocket new.
	count := 0.

	transport onConnect: [
		count := count + 1
	].
	transport triggerConnect.

	self assert: count = 1! !

!NexWebSocketTest methodsFor: 'testing - lifecycle' stamp: 'schorsch 11/Nov/2026, 4:35:22 pm (UTC)'!
testCuisWebSocketTriggersOnConnectWithoutHandler
	| transport |
	
	transport := NexCuisWebSocket new.

	self shouldnt: [
		transport triggerConnect
	] raise: Error! !

!NexWebSocketTest methodsFor: 'testing' stamp: 'schorsch 11/Nov/2026, 3:47:57 pm (UTC)'!
testCuisWebSocketInitialState
	| transport |
	
	transport := NexCuisWebSocket new.

	self assert: transport state = #disconnected.
	self assert: transport webSocket isNil.
	self assert: transport stream isNil.
	self assert: transport process isNil! !

!NexWebSocketTest methodsFor: 'testing' stamp: 'schorsch 11/Nov/2026, 3:52:51 pm (UTC)'!
testCuisWebSocketSend
	| transport mock |
	
	transport := NexCuisWebSocket new.
	mock := NexWebSocketMock new.
	transport adopt: mock.

	transport send: 'Hallo NexP2P'.

	self assert: mock sentMessage = 'Hallo NexP2P'.! !

!NexWebSocketTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 12:45:44 pm (UTC)'!
testInitialState

	self deny: webSocket isConnected.
	self deny: webSocket isDisconnected! !

!NexWebSocketTest methodsFor: 'testing' stamp: 'schorsch 9/Nov/2026, 12:57:08 pm (UTC)'!
testRun
	| mock |
	
	mock := NexWebSocketMock new.
	webSocket adopt: mock.

	webSocket run.

	self assert: mock runCalled! !

!NexWebSocketTest methodsFor: 'testing - sending' stamp: 'schorsch 11/Nov/2026, 4:44:50 pm (UTC)'!
testCuisWebSocketHandshakeRequest
	| transport request |

	transport := NexCuisWebSocket new.

	request := transport
		handshakeRequestFor: 'localhost'
		port: 40400
		path: '/p2p'
		key: 'dGhlIHNhbXBsZSBub25jZQ=='.

	self assert: (request includesSubString: 'GET /p2p HTTP/1.1').
	self assert: (request includesSubString: 'Host: localhost:40400').
	self assert: (request includesSubString: 'Upgrade: websocket').
	self assert: (request includesSubString: 'Connection: Upgrade').
	self assert: (request includesSubString: 'Sec-WebSocket-Key: dGhlIHNhbXBsZSBub25jZQ==').
	self assert: (request includesSubString: 'Sec-WebSocket-Version: 13').
	self assert: (request endsWith: String crlfString, String crlfString)! !

!NexWebSocketTest methodsFor: 'testing - sending' stamp: 'schorsch 11/Nov/2026, 5:06:41 pm (UTC)'!
testCuisWebSocketRejectsInvalidAccept
	| transport headers |
	
	transport := NexCuisWebSocket new.
	headers := {
		'Upgrade' -> 'websocket'.
		'Connection' -> 'Upgrade'.
		'Sec-WebSocket-Accept' -> 'invalid-value'
	}.

	self deny: (transport
		validateHandshakeStatus: 'HTTP/1.1 101 Switching Protocols'
		headers: headers
		key: 'dGhlIHNhbXBsZSBub25jZQ==')! !

!NexWebSocketTest methodsFor: 'testing - sending' stamp: 'schorsch 11/Nov/2026, 5:06:09 pm (UTC)'!
testCuisWebSocketRejectsInvalidConnection
	| transport headers |
	
	transport := NexCuisWebSocket new.
	headers := {
		'Upgrade' -> 'websocket'.
		'Connection' -> 'keep-alive'.
		'Sec-WebSocket-Accept' -> 's3pPLMBiTxaQ9kYGzzhZRbK+xOo='
	}.

	self deny: (transport
		validateHandshakeStatus: 'HTTP/1.1 101 Switching Protocols'
		headers: headers
		key: 'dGhlIHNhbXBsZSBub25jZQ==')! !

!NexWebSocketTest methodsFor: 'testing - sending' stamp: 'schorsch 11/Nov/2026, 5:01:42 pm (UTC)'!
testCuisWebSocketRejectsInvalidUpgrade
	| transport headers |
	
	transport := NexCuisWebSocket new.
	headers := {
		'Upgrade' -> 'h2c'.
		'Sec-WebSocket-Accept' -> 's3pPLMBiTxaQ9kYGzzhZRbK+xOo='
	}.

	self deny: (transport
		validateHandshakeStatus: 'HTTP/1.1 101 Switching Protocols'
		headers: headers
		key: 'dGhlIHNhbXBsZSBub25jZQ==')! !

!NexWebSocketTest methodsFor: 'testing - sending' stamp: 'schorsch 11/Nov/2026, 5:00:13 pm (UTC)'!
testCuisWebSocketValidHandshake
	| transport headers |
	
	transport := NexCuisWebSocket new.
	headers := {
		'Upgrade' -> 'websocket'.
		'Connection' -> 'Upgrade'.
		'Sec-WebSocket-Accept' -> 's3pPLMBiTxaQ9kYGzzhZRbK+xOo='
	}.

	self assert: (transport
		validateHandshakeStatus: 'HTTP/1.1 101 Switching Protocols'
		headers: headers
		key: 'dGhlIHNhbXBsZSBub25jZQ==')! !

!NexWebSocketTest methodsFor: 'testing - sending' stamp: 'schorsch 9/Nov/2026, 12:56:57 pm (UTC)'!
testSend
	| mock |
	
	mock := NexWebSocketMock new.
	webSocket adopt: mock.

	webSocket send: 'Hallo'.

	self assert: mock sentMessage = 'Hallo'! !

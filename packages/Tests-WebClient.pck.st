'From Cuis7.9 [latest update: #8340] on 11 December 2026 at 1:51:49 pm'!
'Description Tests gegen RFC 6455 (websocket 13) https://www.rfc-editor.org/'!
!provides: 'Tests-WebClient' '2.0.0'!
!requires: 'WebClient' '2.0.0' '2.*.*'!
SystemOrganization addCategory: #'Tests-WebClient'!


!classDefinition: #MockSocketStream category: #'Tests-WebClient'!
Object subclass: #MockSocketStream
	instanceVariableNames: 'outBytes connected'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Tests-WebClient'!
!classDefinition: 'MockSocketStream class' category: #'Tests-WebClient'!
MockSocketStream class
	instanceVariableNames: ''!

!classDefinition: #SqueakSSLTest category: #'Tests-WebClient'!
TestCase subclass: #SqueakSSLTest
	instanceVariableNames: 'clientReadQueue serverWriteQueue serverReadQueue clientWriteQueue sslClient sslServer clientProcess serverProcess'
	classVariableNames: 'CertName'
	poolDictionaries: ''
	category: 'Tests-WebClient'!
!classDefinition: 'SqueakSSLTest class' category: #'Tests-WebClient'!
SqueakSSLTest class
	instanceVariableNames: ''!

!classDefinition: #WebClientServerTest category: #'Tests-WebClient'!
TestCase subclass: #WebClientServerTest
	instanceVariableNames: 'server user password oldAuthHandler oldProxyHandler port'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Tests-WebClient'!
!classDefinition: 'WebClientServerTest class' category: #'Tests-WebClient'!
WebClientServerTest class
	instanceVariableNames: ''!

!classDefinition: #WebSocket13IntegrationTest category: #'Tests-WebClient'!
TestCase subclass: #WebSocket13IntegrationTest
	instanceVariableNames: 'server port clientWs serverWs'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Tests-WebClient'!
!classDefinition: 'WebSocket13IntegrationTest class' category: #'Tests-WebClient'!
WebSocket13IntegrationTest class
	instanceVariableNames: ''!

!classDefinition: #WebSocket13Test category: #'Tests-WebClient'!
TestCase subclass: #WebSocket13Test
	instanceVariableNames: 'ws outStream receivedMessages receivedPings receivedPongs'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Tests-WebClient'!
!classDefinition: 'WebSocket13Test class' category: #'Tests-WebClient'!
WebSocket13Test class
	instanceVariableNames: ''!


!WebClientServerTest commentStamp: 'ar 2/24/2010 00:13'!
Tests for both WebClient and WebServer.!

!MockSocketStream methodsFor: 'socket protocol' stamp: 'schorsch 9/Dec/2026, 5:56:57 pm (UTC)'!
destroy

	connected := false! !

!MockSocketStream methodsFor: 'socket protocol' stamp: 'schorsch 9/Dec/2026, 5:56:28 pm (UTC)'!
remoteAddress
	^ #[127 0 0 1]
! !

!MockSocketStream methodsFor: 'socket protocol' stamp: 'schorsch 9/Dec/2026, 5:56:41 pm (UTC)'!
remotePort
	^ 12345
! !

!MockSocketStream methodsFor: 'socket protocol' stamp: 'schorsch 9/Dec/2026, 5:55:50 pm (UTC)'!
socket
	^ self
! !

!MockSocketStream methodsFor: 'stream protocol' stamp: 'schorsch 11/Dec/2026, 12:16:40 pm (UTC)'!
close

	connected := false
! !

!MockSocketStream methodsFor: 'stream protocol' stamp: 'schorsch 11/Dec/2026, 12:16:32 pm (UTC)'!
contents

	^ outBytes contents
! !

!MockSocketStream methodsFor: 'stream protocol' stamp: 'schorsch 11/Dec/2026, 12:16:29 pm (UTC)'!
contentsAsString

	^ UnicodeString fromUtf8Bytes: outBytes contents
! !

!MockSocketStream methodsFor: 'stream protocol' stamp: 'schorsch 9/Dec/2026, 5:54:25 pm (UTC)'!
flush
	"No-op im Speicher"
! !

!MockSocketStream methodsFor: 'stream protocol' stamp: 'schorsch 11/Dec/2026, 12:16:20 pm (UTC)'!
isConnected

	^ connected
! !

!MockSocketStream methodsFor: 'stream protocol' stamp: 'schorsch 9/Dec/2026, 5:53:45 pm (UTC)'!
nextPut: aByteOrChar
	| byte |

	byte := aByteOrChar isCharacter
		ifTrue: [ aByteOrChar codePoint ]
		ifFalse: [ aByteOrChar ].
	outBytes nextPut: byte
! !

!MockSocketStream methodsFor: 'stream protocol' stamp: 'schorsch 11/Dec/2026, 12:16:08 pm (UTC)'!
nextPutAll: aStringOrBytes

	aStringOrBytes isString
		ifTrue: [ outBytes nextPutAll: aStringOrBytes asUtf8Bytes ]
		ifFalse: [ outBytes nextPutAll: aStringOrBytes ]
! !

!MockSocketStream methodsFor: 'initializing' stamp: 'schorsch 9/Dec/2026, 5:52:58 pm (UTC)'!
initialize
	super initialize.
	outBytes := WriteStream on: (ByteArray new: 256).
	connected := true
! !

!SqueakSSLTest methodsFor: 'setup' stamp: 'ar 31/Jul/2010, 12:00:00 am (UTC)'!
certName
	"Answer the name of the cert to use in tests"
	
	^self class certName! !

!SqueakSSLTest methodsFor: 'setup' stamp: 'ar 27/Nov/2011, 2:25:00 pm (UTC)'!
expectedFailures
	"If we don't have a cert all the tests fail"

	SqueakSSL platformName = 'Mac OS' ifTrue:[
		"The following tests all need certificate selection
		to work properly."
		^#(
			testConnectAccept 
			testEncryptDecrypt 
			testMultiFrameDecrypt 
			testSingleByteDecrypt
			testSplitTlsFrameRead
			testStreamAccept
			testStreamConnect
			testStreamTransfer
		)
	] ifFalse:[^#()].! !

!SqueakSSLTest methodsFor: 'setup' stamp: 'ar 19/Jul/2010, 12:28:00 am (UTC)'!
hasCertInfo
	"Returns true if we have cert information available"

	^self class certName notNil! !

!SqueakSSLTest methodsFor: 'setup' stamp: 'ar 30/Jul/2010, 11:55:00 pm (UTC)'!
port
	^8844! !

!SqueakSSLTest methodsFor: 'setup' stamp: 'ar 17/Jun/2012, 2:28:00 pm (UTC)'!
secureSocket
	^SqueakSSL secureSocket! !

!SqueakSSLTest methodsFor: 'setup' stamp: 'ar 17/Jun/2012, 2:21:00 pm (UTC)'!
secureSocketStream
	^SqueakSSL secureSocketStream! !

!SqueakSSLTest methodsFor: 'setup' stamp: 'ar 16/Nov/2011, 7:40:00 pm (UTC)'!
setUp
	"The default setUp"

	self class ensureValidCert.

	clientReadQueue := serverWriteQueue := SharedQueue new.
	serverReadQueue := clientWriteQueue := SharedQueue new.
	
	sslClient := SqueakSSL new.
	sslClient readBlock:[:buffer| | inbuf |
		inbuf := clientReadQueue next.
		buffer replaceFrom: 1 to: inbuf size with: inbuf startingAt: 1.
		inbuf size.
	].
	sslClient writeBlock:[:buffer :count| 
		clientWriteQueue nextPut: (buffer copyFrom: 1 to: count)
	].

	sslServer := SqueakSSL new.
	sslServer certName: self certName.
	sslServer readBlock:[:buffer| | inbuf |
		inbuf := serverReadQueue next.
		buffer replaceFrom: 1 to: inbuf size with: inbuf startingAt: 1.
		inbuf size.
	].
	sslServer writeBlock:[:buffer :count| 
		serverWriteQueue nextPut: (buffer copyFrom: 1 to: count)
	].
! !

!SqueakSSLTest methodsFor: 'setup' stamp: 'ar 16/Jul/2010, 12:07:00 am (UTC)'!
tearDown
	"Shut down everything"

	clientProcess ifNotNil:[clientProcess terminate].
	serverProcess ifNotNil:[serverProcess].
	sslClient ifNotNil:[sslClient destroy].
	sslServer ifNotNil:[sslServer destroy].
! !

!SqueakSSLTest methodsFor: 'tests' stamp: 'jmv 26/Jun/2017, 12:16:53 am (UTC)'!
testConnectAccept
	"Tests the SqueakSSL server and client handshake. "

	| buf process |
	process := Processor activeProcess.

	"Separate queues so we can watch the handshake"
	clientReadQueue := SharedQueue new.
	serverWriteQueue := SharedQueue new.
	serverReadQueue := SharedQueue new.
	clientWriteQueue := SharedQueue new.

	"Start the connect and accept loop"
	clientProcess := [
		[sslClient connect] 
			on: Error 
			do:[:ex| process signalException: ex]. "uncomment for debugging"
	] newProcess.
	clientProcess resumeAt: Processor activePriority + 1.
	serverProcess := [
		[sslServer accept]
			on: Error 
			do:[:ex| process signalException: ex]. "uncomment for debugging"
	] newProcess.
	serverProcess resumeAt: Processor activePriority + 1.

	"Do the handshake"
	buf := clientWriteQueue next.
	serverReadQueue nextPut: buf.
	buf := serverWriteQueue next.
	clientReadQueue nextPut: buf.

	buf := clientWriteQueue next.
	serverReadQueue nextPut: buf.
	buf := serverWriteQueue next.
	clientReadQueue nextPut: buf.

	"Both client and server should now be connected"
	self assert:(clientProcess isTerminated).
	self assert:(serverProcess isTerminated).

	self assert: sslClient isConnected.
	self assert: sslServer isConnected.
! !

!SqueakSSLTest methodsFor: 'tests' stamp: 'ar 18/Jul/2010, 5:59:00 pm (UTC)'!
testEncryptDecrypt
	"Simple encrypt/decrypt test with a single frame of data.
	Ensures that the common case works properly."

	| encrypted decrypted |

	self testConnectAccept.

	encrypted := sslClient encrypt: 'Client to Server'.
	decrypted := sslServer decrypt: encrypted.

	self assert: decrypted = 'Client to Server'.

	encrypted := sslServer encrypt: 'Server to Client'.
	decrypted := sslClient decrypt: encrypted.

	self assert: decrypted = 'Server to Client'.
! !

!SqueakSSLTest methodsFor: 'tests' stamp: 'ar 19/Nov/2011, 8:55:00 pm (UTC)'!
testFaceBookAPI
	"Facebook sends incomplete data during SSL handshake. 
	Useful for testing an edge condition in SqueakSSL."

	Smalltalk at: #WebClient ifPresent:[:webClient|
		self shouldnt:[
			[webClient httpGet: 'https://graph.facebook.com/oauth/access_token']
				"Allow certificate errors on the Mac since cert validation isn't
				implemented yet."
				on: SqueakSSLCertificateError do:[:ex|
					SqueakSSL platformName = 'Mac OS'
						ifTrue:[ex resume]
						ifFalse:[ex pass]].
		] raise: Error.
	]..
! !

!SqueakSSLTest methodsFor: 'tests' stamp: 'jmv 26/Jun/2017, 12:31:50 am (UTC)'!
testGooglePopStream
	"This tests the dreaded data-in-last-handshake problem that some people
	have been seeing. Google mail (at times) sends the first data chunk together
	with the last handshake and the Windows SSL code did not handle that correctly"

	"self run: #testGooglePopStream"
	| hostName address socket response stream |
	hostName := 'pop.gmail.com'.
	address := NetNameResolver addressForName: hostName.
	socket := Socket newTCP.
	socket connectTo: address port: 995.
	socket waitForConnectionFor: 10.
	stream := self secureSocketStream on: socket.
	[
		stream sslConnect.
		response := stream upToAll: String crlfString.
		self assert: response notEmpty.
	] ensure:[stream destroy].
! !

!SqueakSSLTest methodsFor: 'tests' stamp: 'ar 25/Jul/2010, 8:39:00 pm (UTC)'!
testMultiFrameDecrypt
	"A test verifying that even if we feed multiple encrypted frames at once
	we get them one-by-one out of the decryptor. Mainly a test to ensure
	consistent plugin behavior."

	| encrypted decrypted |

	"Also does setup"
	self testConnectAccept.

	"Encrypt the text"
	encrypted := #(
		'Hello World'
		'This is a test'
		'How do you do'
	) collect:[:each| sslClient encrypt: each].

	"Now feed the the encrypted contents at once to the decryptor"
	decrypted := sslServer decrypt: (encrypted inject:'' into:[:a :b| a, b]).

	"This should only decrypt the first frame"
	self assert: decrypted = 'Hello World'.

	"The second time (with no input) we should get the second piece."
	decrypted := sslServer decrypt: ''.
	self assert: decrypted = 'This is a test'.

	"The third time (with extra input) we should get the last piece from the first round."
	encrypted := sslClient encrypt: 'More data is coming'.
	decrypted := sslServer decrypt: encrypted.
	self assert: decrypted = 'How do you do'.

	"And finally the last piece"
	decrypted := sslServer decrypt: ''.
	self assert: decrypted = 'More data is coming'.
! !

!SqueakSSLTest methodsFor: 'tests' stamp: 'jmv 13/Apr/2023, 6:52:08 pm (UTC)'!
testSSLSockets
	"Connect client and server"
	| client listener server sema connectProcess |
	[listener := SecureSocket newTCP.
	listener listenOn: self port backlogSize: 4.
	client := SecureSocket newTCP.
	client connectTo: #[127 0 0 1] port: self port.
	server := listener waitForAcceptFor: 1.

	"Perform SSL handshake"
	sema := Semaphore new.
	[connectProcess := Processor activeProcess.
	 client sslConnect.
	 sema signal] fork.
	server sslAccept: self certName.
	sema wait.

	"Send data"
	client sendData: 'Hello World'.
	server waitForDataFor: 1.
	self assert: server receiveData = 'Hello World']
		ensure:
			[listener ifNotNil:[listener destroy].
			client ifNotNil:[client destroy].
			server ifNotNil:[server destroy].
			connectProcess ifNotNil: [connectProcess terminate]]! !

!SqueakSSLTest methodsFor: 'tests' stamp: 'ar 18/Jul/2010, 5:58:00 pm (UTC)'!
testSingleByteDecrypt
	"A test verifying that even if we feed the decryptor with single bytes it 
	produces the correct output. Mainly a test that the underlying plugin 
	deals with corner cases correctly."

	| encrypted decrypted |

	"Also does setup"
	self testConnectAccept.

	"Encrypt the text"
	encrypted := sslClient encrypt: 'Hello World'.

	"Now feed the encrypted contents byte-by-byte into the decryptor"
	1 to: encrypted size-1 do:[:i|
		decrypted := sslServer decrypt: (encrypted copyFrom: i to: i).
		self assert: decrypted isEmpty.
	].

	"And upon feeding the last byte we expect the result"
	decrypted := sslServer decrypt: (encrypted last: 1).
	self assert: decrypted = 'Hello World'.! !

!SqueakSSLTest methodsFor: 'tests' stamp: 'jmv 2/Aug/2017, 4:05:46 pm (UTC)'!
testSocketAccept
	"Tests the SecureSocketStream server handshake. "

	| process listener clientSocket serverSocket |
	process := Processor activeProcess.

	[listener := self secureSocket newTCP.
	listener listenOn: self port backlogSize: 4.
	clientSocket := Socket newTCP.
	clientSocket connectTo: #[127 0 0 1] port: self port.
	clientSocket waitForConnectionFor: 1.
	serverSocket := listener waitForAcceptFor: 1.
	self assert: clientSocket isConnected.
	self assert: serverSocket notNil.
	self assert: serverSocket isConnected.

	"Set up the client for the handshake"
	sslClient on: clientSocket.
	clientProcess := [
		[sslClient connect]
			on: Error 
			do:[:ex| process signalException: ex].
	] newProcess.
	clientProcess resumeAt: Processor activePriority + 1.

	"Set up the server"
	serverSocket sslAccept: self certName.
	self assert: serverSocket isConnected.
	] ensure:[
		listener ifNotNil:[listener destroy].
		clientSocket ifNotNil:[clientSocket destroy].
		serverSocket ifNotNil:[serverSocket destroy].
	].! !

!SqueakSSLTest methodsFor: 'tests' stamp: 'jmv 2/Aug/2017, 4:06:08 pm (UTC)'!
testSocketConnect
	"Tests the SecureSocket client handshake. "

	| process listener clientSocket serverSocket |
	process := Processor activeProcess.

	[listener := Socket newTCP.
	listener listenOn: self port backlogSize: 4.
	clientSocket := self secureSocket newTCP.
	clientSocket connectTo: #[127 0 0 1] port: self port.
	clientSocket waitForConnectionFor: 1.
	serverSocket := listener waitForAcceptFor: 1.
	self assert: clientSocket isConnected.
	self assert: serverSocket notNil.
	self assert: serverSocket isConnected.

	"Set up the server for the handshake"
	sslServer on: serverSocket.
	serverProcess := [
		[sslServer accept]
			on: Error 
			do:[:ex| process signalException: ex]. "uncomment for debugging"
	] newProcess.
	serverProcess resumeAt: Processor activePriority + 1.

	"Set up the client using SecureSocketStream"
	clientSocket sslConnect.
	clientSocket isConnected.
	] ensure:[
		listener ifNotNil:[listener destroy].
		clientSocket ifNotNil:[clientSocket destroy].
		serverSocket ifNotNil:[serverSocket destroy].
	].! !

!SqueakSSLTest methodsFor: 'tests' stamp: 'jmv 26/Jun/2017, 12:17:36 am (UTC)'!
testSplitTlsFrameRead
	"Tests the SecureSocketStream client handshake. "

	| process listener clientSocket serverSocket secureStream char |
	process := Processor activeProcess.

	[listener := Socket newTCP.
	listener listenOn: self port backlogSize: 4.
	clientSocket := Socket newTCP.
	clientSocket connectTo: #[127 0 0 1] port: self port.
	clientSocket waitForConnectionFor: 1.
	serverSocket := listener waitForAcceptFor: 1.
	self assert: clientSocket isConnected.
	self assert: serverSocket notNil.
	self assert: serverSocket isConnected.

	"Set up the server for the handshake"
	sslServer on: serverSocket.
	serverProcess := [ | encrypted |
		[sslServer accept.
		encrypted := sslServer encrypt: 'Hello World'.
		1 to: encrypted size do:[:i|
			sslServer writeData: (encrypted copyFrom: i to: i) count: 1.
			(Delay forMilliseconds: 10) wait.
		].
		] on: Error 
			do:[:ex| process signalException: ex]. "uncomment for debugging"
	] newProcess.
	serverProcess resumeAt: Processor activePriority + 1.

	"Set up the client using SecureSocketStream"
	secureStream := SecureSocketStream on: clientSocket.
	secureStream sslConnect.
	self assert: secureStream isConnected.
	char := secureStream next.
	self assert: char = $H.
	] ensure:[
		listener ifNotNil:[listener destroy].
		clientSocket ifNotNil:[clientSocket destroy].
		serverSocket ifNotNil:[serverSocket destroy].
		secureStream ifNotNil:[secureStream destroy].
	].! !

!SqueakSSLTest methodsFor: 'tests' stamp: 'jmv 26/Jun/2017, 12:17:56 am (UTC)'!
testStreamAccept
	"Tests the SecureSocketStream server handshake. "

	| process listener clientSocket serverSocket secureStream |
	process := Processor activeProcess.

	[listener := Socket newTCP.
	listener listenOn: self port backlogSize: 4.
	clientSocket := Socket newTCP.
	clientSocket connectTo: #[127 0 0 1] port: self port.
	clientSocket waitForConnectionFor: 1.
	serverSocket := listener waitForAcceptFor: 1.
	self assert: clientSocket isConnected.
	self assert: serverSocket notNil.
	self assert: serverSocket isConnected.

	"Set up the client for the handshake"
	sslClient on: clientSocket.
	clientProcess := [
		[sslClient connect]
			on: Error 
			do:[:ex| process signalException: ex].
	] newProcess.
	clientProcess resumeAt: Processor activePriority + 1.

	"Set up the client using SecureSocketStream"
	secureStream := SecureSocketStream on: serverSocket.
	secureStream sslAccept: self certName.
	self assert: secureStream isConnected.
	] ensure:[
		listener ifNotNil:[listener destroy].
		clientSocket ifNotNil:[clientSocket destroy].
		serverSocket ifNotNil:[serverSocket destroy].
		secureStream ifNotNil:[secureStream destroy].
	].! !

!SqueakSSLTest methodsFor: 'tests' stamp: 'jmv 26/Jun/2017, 12:18:15 am (UTC)'!
testStreamConnect
	"Tests the SecureSocketStream client handshake. "

	| process listener clientSocket serverSocket secureStream |
	process := Processor activeProcess.

	[listener := Socket newTCP.
	listener listenOn: self port backlogSize: 4.
	clientSocket := Socket newTCP.
	clientSocket connectTo: #[127 0 0 1] port: self port.
	clientSocket waitForConnectionFor: 1.
	serverSocket := listener waitForAcceptFor: 1.
	self assert: clientSocket isConnected.
	self assert: serverSocket notNil.
	self assert: serverSocket isConnected.

	"Set up the server for the handshake"
	sslServer on: serverSocket.
	serverProcess := [
		[sslServer accept]
			on: Error 
			do:[:ex| process signalException: ex]. "uncomment for debugging"
	] newProcess.
	serverProcess resumeAt: Processor activePriority + 1.

	"Set up the client using SecureSocketStream"
	secureStream := SecureSocketStream on: clientSocket.
	secureStream sslConnect.
	self assert: secureStream isConnected.
	] ensure:[
		listener ifNotNil:[listener destroy].
		clientSocket ifNotNil:[clientSocket destroy].
		serverSocket ifNotNil:[serverSocket destroy].
		secureStream ifNotNil:[secureStream destroy].
	].! !

!SqueakSSLTest methodsFor: 'tests' stamp: 'jmv 26/Jun/2017, 12:18:35 am (UTC)'!
testStreamTransfer
	"Tests the SecureSocketStream data transfer"

	| listener clientSocket serverSocket serverStream clientStream |
	[listener := Socket newTCP.
	listener listenOn: self port backlogSize: 4.
	clientSocket := Socket newTCP.
	clientSocket connectTo: #[127 0 0 1] port: self port.
	clientSocket waitForConnectionFor: 1.
	serverSocket := listener waitForAcceptFor: 1.
	self assert: clientSocket isConnected.
	self assert: serverSocket notNil.
	self assert: serverSocket isConnected.

	"Set up client and server streams"
	serverStream := self secureSocketStream on: serverSocket.
	serverProcess := [
		[serverStream sslAccept: self certName] 
			on: Error do:[:ex| serverStream destroy].
	] newProcess.
	serverProcess resumeAt: Processor activePriority + 1.

	clientStream := self secureSocketStream on: clientSocket.
	clientStream sslConnect.
	self assert: clientStream isConnected.
	self assert: serverStream isConnected.
	clientStream nextPutAll: 'Hello World'; flush.
	self assert: (serverStream next: 11) = 'Hello World'.
	serverStream nextPutAll: 'The other way'; flush.
	self assert: (clientStream next: 13) = 'The other way'.

	] ensure:[
		listener ifNotNil:[listener destroy].
		clientSocket ifNotNil:[clientSocket destroy].
		serverSocket ifNotNil:[serverSocket destroy].
		clientStream ifNotNil:[clientStream destroy].
		serverStream ifNotNil:[serverStream destroy].
	].! !

!SqueakSSLTest methodsFor: 'tests' stamp: 'ar 27/Nov/2011, 2:26:00 pm (UTC)'!
testYahooOpenID
	"Yahoo sends an SSL shutdown sequence which we didn't handle in the past.
	Also, there were some issues with SecureSocketStream that were unearthed
	by using it via WebClient's chunking method (not easy to reproduce without WC)."

	Smalltalk at: #WebClient ifPresent:[:webClient|
		self shouldnt:[
			[webClient httpGet: 'https://open.login.yahooapis.com/openid/op/auth']
				"Allow certificate errors on the Mac since cert validation isn't
				implemented yet."
				on: SqueakSSLCertificateError do:[:ex|
					SqueakSSL platformName = 'Mac OS'
						ifTrue:[ex resume]
						ifFalse:[ex pass]].
		] raise: Error.
	].! !

!SqueakSSLTest class methodsFor: 'accessing' stamp: 'ar 18/Jul/2010, 1:35:00 am (UTC)'!
certName
	"The name of the cert to use for the test"

	^CertName! !

!SqueakSSLTest class methodsFor: 'accessing' stamp: 'ar 19/Jul/2010, 1:06:00 am (UTC)'!
certName: aString
	"The name of the cert to use for the test.
		SqueakSSLTest certName: nil.
		SqueakSSLTest certName: 'Internet Widgits Pty'.
		SqueakSSLTest certName: '/home/andreas/certs/testcert.pem'.
	"

	CertName := aString! !

!SqueakSSLTest class methodsFor: 'utilities' stamp: 'ar 17/Jun/2012, 5:58:00 pm (UTC)'!
ensureValidCert
	"Ensure that we have a valid certificate for the tests"

	CertName := SqueakSSL ensureSampleCert.
! !

!WebClientServerTest methodsFor: 'tests - json' stamp: 'ar 10/Feb/2012, 4:47:00 pm (UTC)'!
decode: aString
	"Decodes the given string"
	
	^WebUtils jsonDecode: aString readStream! !

!WebClientServerTest methodsFor: 'tests - json' stamp: 'ar 10/Feb/2012, 4:47:00 pm (UTC)'!
encode: anObject
	"Encodes the given object"
	
	^WebUtils jsonEncode: anObject! !

!WebClientServerTest methodsFor: 'tests - json' stamp: 'ar 10/Feb/2012, 4:46:00 pm (UTC)'!
testArrays
	"Test array encodings"

	self assert: (self decode: '[]') = #().
	self assert: (self decode: '[[]]') = #(#()).
	self assert: (self decode: '[[], []]') = #(#() #()).
	self assert: (self decode: '["hello", "world", 123]') = #('hello' 'world' 123).
	self assert: (self decode: '[["true", false, null]]') = #(('true' false nil)).

	self assert: (self encode: #()) =  '[]'.
	self assert: (self encode: #(#())) = '[[]]'.
	self assert: (self encode: #(#() #()) ) = '[[], []]'.
	self assert: (self encode: #('hello' 'world' 123)) = '["hello", "world", 123]'.
	self assert: (self encode: #(('true' false nil))) = '[["true", false, null]]'.

	self should: [self decode: '['] raise: Error.
	self should: [self decode: '[}'] raise: Error.
	self should: [self decode: '{[}'] raise: Error.
	self should: [self decode: '[[[]]'] raise: Error.
! !

!WebClientServerTest methodsFor: 'tests - json' stamp: 'jmv 29/Aug/2026, 9:41:36 pm (UTC)'!
testDictionaries
	"Test dictionary encodings"

	self assert: (self decode: '{}') = (Dictionary new).

	self assert: (self decode: '{"foo" : "bar"}')
		equals: (Dictionary newFromPairs: {
			'foo'. 'bar'
		}).

	self assert: (self decode: '{"stuff" : [[], 42, "hello"]}')
		equals: (Dictionary newFromPairs: {
			'stuff'. #(() 42 'hello')
		}).

	self assert: (self decode: '{"x" : 42, "y": "77", "z": 0.1}')
		equals: (Dictionary newFromPairs: {
			'x'. 42.
			'y'. '77'.
			'z'. 0.1
		}).

	self assert: (self decode: '{"a" : {"1":2, "3":4},  "b" : 1}')
		equals: (Dictionary newFromPairs: {
			'a'. (Dictionary newFromPairs: {'1'. 2. '3'. 4}).
			'b'. 1
		}).

	self assert: (self decode: '{"a" : {"1":2},  "b" : 1}')
		equals: (Dictionary newFromPairs: {
			'a'. (Dictionary newFromPairs: {'1'. 2}).
			'b'. 1
		}).

	self assert: (self decode: '{"a" : {},  "b" : 1}')
		equals: (Dictionary newFromPairs: {
			'a'. (Dictionary newFromPairs: {}).
			'b'. 1
		}).


	self assert: (self encode: Dictionary new) = '{}'.

	self assert: (self encode: (Dictionary newFromPairs: {
			'foo'. 'bar'
		})) equals: '{"foo": "bar"}'.

	self assert: (self encode: (Dictionary newFromPairs: {
			'stuff'. #(() 42 'hello')
		})) equals: '{"stuff": [[], 42, "hello"]}'.

	self assert: (self encode: (Dictionary newFromPairs: {
			'x'. 42.
			'y'. '77'.
			'z'. 0.1
		})) equals: '{"x": 42, "y": "77", "z": 0.1}'.

	self should: [self decode: '{'] raise: Error.
	self should: [self decode: '{]'] raise: Error.
	self should: [self decode: '[{]'] raise: Error.
	self should: [self decode: '{"a"}'] raise: Error.
	self should: [self decode: '{42: "hello"}'] raise: Error.
	self should: [self decode: '{"a" : 42,}'] raise: Error.
	self should: [self decode: '{"a" : 42 "b": 33}'] raise: Error.

	self should: [self encode: (Dictionary newFromPairs: {1. 1})] raise: Error.! !

!WebClientServerTest methodsFor: 'tests - json' stamp: 'ar 10/Feb/2012, 4:47:00 pm (UTC)'!
testNilTrueFalse
	"Test encodings of nil, true, false"

	self assert: (self decode: 'true') = true.
	self assert: (self decode: 'false') = false.
	self assert: (self decode: 'null') = nil.

	self assert: (self encode: true) = 'true'.
	self assert: (self encode: false) = 'false'.
	self assert: (self encode: nil) = 'null'.

	self should: [self decode: 'nul'] raise: Error.
	self should: [self decode: 'nullll'] raise: Error.
	self should: [self decode: 'tru'] raise: Error.
	self should: [self decode: 'falsef'] raise: Error.
	self should: [self decode: 'truefalse'] raise: Error.
! !

!WebClientServerTest methodsFor: 'tests - json' stamp: 'topa 20/Apr/2015, 5:49:00 pm (UTC)'!
testNumbers
	"Test the encodings of numbers"

	self assert: 42 equals: (self decode: '42').
	self assert: -123 equals: (self decode: '-0123').
	self assert: 42.3 equals: (self decode: '42.3').
	self assert: -42.3e44 equals: (self decode: '-42.3e44').
	self assert: -0.0 equals: (self decode: '-0.0e0').

	self assert: '42' equals: (self encode: 42).
	self assert: '-123' equals: (self encode: -123).
	self assert: '42.3' equals: (self encode: 42.3).
	self assert: '-4.23e45' equals: (self encode: -42.3e44).
	self assert: '-0.0' equals: (self encode: -0.0e0).

	self should: [self decode: '0x123'] raise: Error.
	self should: [self decode: '-.e'] raise: Error.
! !

!WebClientServerTest methodsFor: 'tests - json' stamp: 'jmv 10/Jan/2023, 5:37:56 pm (UTC)'!
testStrings
	"Test string encodings"

	self assert: (self decode: '"Hello World"') = 'Hello World'.
	self assert: (self decode: '"\"Hello World\""') = '"Hello World"'.
	self assert: (self decode: '"foo\\bar\/baz"') = 'foo\bar/baz'.
	self assert: (self decode: '""') = ''.
	self assert: (self decode: '"foo \u0026 bar"') = 'foo & bar'.
	self assert: (self decode: '"\r\n"') = String crlfString.
	self assert: (self decode: '"\u041F\u0440\u0430\u0432\u0434\u0430"') equals: ( 'Правда' ).

	self assert: (self encode: 'Hello World') = '"Hello World"'.
	self assert: (self encode: '"Hello World"') = '"\"Hello World\""'.
	self assert: (self encode: 'foo\bar/baz') = '"foo\\bar\/baz"'.
	self assert: (self encode: '') = '""'.

	self assert: (self encode: 'foo &#x100; bar') =  '"foo &#x100; bar"' . "mhhhh"
	self assert: (self encode: String crlfString) = '"\r\n"'.

	self assert: (self encode: (UnicodeString fromUtf8Bytes: #[208 159 209 128 208 176 208 178 208 180 208 176]))
		equals: '"\u041F\u0440\u0430\u0432\u0434\u0430"'. "mhhhh"

	self should: [self decode: '"hello'] raise: Error.
	self should: [self decode: '"\'] raise: Error.
	self should: [self decode: '"\"'] raise: Error.! !

!WebClientServerTest methodsFor: 'setup' stamp: 'SvenVanCaekenberghe 14/Jun/2010, 6:49:00 pm (UTC)'!
localHostUrl
	^'http://localhost:', self port asString! !

!WebClientServerTest methodsFor: 'setup' stamp: 'fbs 5/Apr/2013, 1:25:00 am (UTC)'!
port
	"Use a random port to minimise chances of concurrently running test suites clashing."
	^ port
		ifNil: [port := (10000 to: 50000) atRandom]! !

!WebClientServerTest methodsFor: 'setup' stamp: 'ar 10/Feb/2012, 4:27:00 pm (UTC)'!
setUp
	server := WebServer new listenOn: self port.
	server passwordAt: 'user' realm: 'test' put: 'pass'.
! !

!WebClientServerTest methodsFor: 'setup' stamp: 'ar 10/Feb/2012, 4:27:00 pm (UTC)'!
tearDown
	server ifNotNil:[server destroy].
! !

!WebClientServerTest methodsFor: 'tests - oauth' stamp: 'ar 24/Aug/2010, 12:56:00 am (UTC)'!
oAuthParams
	"The base parameter set for oauth related tests.
	Example values taken from 
		http://oauth.googlecode.com/svn/code/javascript/example/signature.html
	"

	^Dictionary newFromPairs: {
		"Consumer key and secret"
		'oauth_consumer_key'. 		'abcd'.
		'oauth_consumer_secret'.	'efgh'.

		"Token key and secret"
		'oauth_token'.	'ijkl'.
		'oauth_token_secret'. 'mnop'.
		
		'oauth_timestamp'. '1281668113'.
		'oauth_nonce'.	'FWNkVaRJVzE'.
		
		"Twitter uses oauth 1.0 with HMAC-SHA1"
		'oauth_version'.				'1.0'.
		'oauth_signature_method'.	'HMAC-SHA1'.
	}.! !

!WebClientServerTest methodsFor: 'tests - oauth' stamp: 'ar 12/Aug/2010, 12:20:00 am (UTC)'!
testHmacSha1
	"Test the SHA1 HMAC algorithm"

	| key message |
	key := 'MCD8BKwGdgPHvAuvgvz4EQpqDAtx89grbuNMRd7Eh98&'.
	message := 'POST&https%3A%2F%2Fapi.twitter.com%2Foauth%2Frequest_token&oauth_callback%3Dhttp%253A%252F%252Flocalhost%253A3005%252Fthe_dance%252Fprocess_callback%253Fservice_provider_id%253D11%26oauth_consumer_key%3DGDdmIQH6jhtmLUypg82g%26oauth_nonce%3DQP70eNmVz8jvdPevU3oJD2AfF7R7odC2XJcn4XlZJqk%26oauth_signature_method%3DHMAC-SHA1%26oauth_timestamp%3D1272323042%26oauth_version%3D1.0'.

	self assert: (WebUtils hmacSha1: message key: key) base64Encoded = '8wUi7m5HFQy76nowoCThusfgB+Q='! !

!WebClientServerTest methodsFor: 'tests - oauth' stamp: 'jmv 13/Apr/2023, 6:47:22 pm (UTC)'!
testSignOAuthGet
	"Ensure that we can sign a request correctly using OAuth.
	Example values taken from 
		http://oauth.googlecode.com/svn/code/javascript/example/signature.html
	"

	| request |
	request := WebRequest new.
	request method: 'GET'.
	WebUtils oAuthSign: request 
				url: 'http://host.net/resource'
				using: self oAuthParams.
	self assert: (request headerAt: 'Authorization')
		equals: ( 'OAuth oauth_consumer_key="abcd",oauth_nonce="FWNkVaRJVzE",oauth_signature_method="HMAC-SHA1",oauth_timestamp="1281668113",oauth_token="ijkl",oauth_version="1.0",oauth_signature="dSI3zjYnriSnaB787UH2NDcS8Ss%3D"'  withLineEndings: String crString).! !

!WebClientServerTest methodsFor: 'tests - oauth' stamp: 'ar 24/Aug/2010, 1:04:00 am (UTC)'!
testSignOAuthGetDupFields
	"Ensure that we can sign a request with duplicate fields correctly using OAuth.
	Example values taken from 
		http://oauth.googlecode.com/svn/code/javascript/example/signature.html
	"

	| request |
	request := WebRequest new.
	request method: 'GET'.
	WebUtils oAuthSign: request 
				url: 'http://host.net/resource?name=value&name=value'
				using: self oAuthParams.
	self assert: (request headerAt: 'Authorization')
		equals: 'OAuth oauth_consumer_key="abcd",oauth_nonce="FWNkVaRJVzE",oauth_signature_method="HMAC-SHA1",oauth_timestamp="1281668113",oauth_token="ijkl",oauth_version="1.0",oauth_signature="30p67coAX8YbxCKAGfaimydYK6g%3D"'.
! !

!WebClientServerTest methodsFor: 'tests - oauth' stamp: 'ar 24/Aug/2010, 1:07:00 am (UTC)'!
testSignOAuthGetFields
	"Ensure that we can sign a GET request with fields correctly using OAuth.
	Example values taken from 
		http://oauth.googlecode.com/svn/code/javascript/example/signature.html
	"

	| request |
	request := WebRequest new.
	request method: 'GET'.
	WebUtils oAuthSign: request 
				url: 'http://host.net/resource?name=value'
				using: self oAuthParams.
	self assert: (request headerAt: 'Authorization')
		equals: 'OAuth oauth_consumer_key="abcd",oauth_nonce="FWNkVaRJVzE",oauth_signature_method="HMAC-SHA1",oauth_timestamp="1281668113",oauth_token="ijkl",oauth_version="1.0",oauth_signature="N6TOtNK6h3u9zqjqaF2kgpIVb%2F8%3D"'.
! !

!WebClientServerTest methodsFor: 'tests - oauth' stamp: 'ar 24/Aug/2010, 1:04:00 am (UTC)'!
testSignOAuthPostFields
	"Ensure that we can sign a POST request with fields correctly using OAuth.
	Example values taken from 
		http://oauth.googlecode.com/svn/code/javascript/example/signature.html
	"

	| request |
	request := WebRequest new.
	request method: 'POST'.
	WebUtils oAuthSign: request 
				url: 'http://host.net/resource'
				extra:{'name' -> 'value'}
				using: self oAuthParams.
	self assert: (request headerAt: 'Authorization')
		equals: 'OAuth oauth_consumer_key="abcd",oauth_nonce="FWNkVaRJVzE",oauth_signature_method="HMAC-SHA1",oauth_timestamp="1281668113",oauth_token="ijkl",oauth_version="1.0",oauth_signature="E7yVjmf%2F8UTF9ij15CtbBBhulMw%3D"'.
! !

!WebClientServerTest methodsFor: 'tests - oauth' stamp: 'ar 24/Aug/2010, 1:04:00 am (UTC)'!
testSignOAuthUrlEncoding
	"Ensure that we can sign a request requiring url-encoded oauth params.
	Example values taken from 
		http://oauth.googlecode.com/svn/code/javascript/example/signature.html
	"

	| params request |
	"Consumer Key with url-encoded characters"
	params := self oAuthParams.
	params at: 'oauth_consumer_key' put: 'key with spaces'.

	request := WebRequest new.
	request method: 'GET'.
	WebUtils oAuthSign: request 
				url: 'http://host.net/resource'
				using: params.
	self assert: (request headerAt: 'Authorization')
		equals: 'OAuth oauth_consumer_key="key%20with%20spaces",oauth_nonce="FWNkVaRJVzE",oauth_signature_method="HMAC-SHA1",oauth_timestamp="1281668113",oauth_token="ijkl",oauth_version="1.0",oauth_signature="%2FxrAsx0Utt3V6ZbX00jWWpkqrvg%3D"'.! !

!WebClientServerTest methodsFor: 'tests - auth' stamp: 'ar 10/Feb/2012, 4:26:00 pm (UTC)'!
testAuthException
	"Test client and server handling of digest auth"

	| resp client |
	server addService: '/test/auth' action:[:req | 
		server authenticate: req realm: 'test' methods: #(digest) do:[
			req send200Response: 'ok'
		].
	].

	client := WebClient new.
	self should:[client httpGet: self localHostUrl, '/test/auth'] 
		raise: WebAuthRequired.

	client allowAuth: false.
	self shouldnt:[resp := client httpGet: self localHostUrl, '/test/auth'] 
		raise: WebAuthRequired.
	self assert: resp code = 401.
! !

!WebClientServerTest methodsFor: 'tests - auth' stamp: 'ar 10/Feb/2012, 4:53:00 pm (UTC)'!
testBasicAuth
	"Test client and server basic auth"

	| resp reqHeader |
	server addService: '/test/auth' action:[:req | 
		server authenticate: req realm: 'test' methods: #(basic) do:[
			reqHeader := req headerAt: 'Authorization'.
			req send200Response: 'ok'
		].
	].
	resp := WebClient new httpGet: self localHostUrl, '/test/auth'.
	self assert: resp code = 401.

	[resp := WebClient httpGet: self localHostUrl, '/test/auth'] 
		on: WebAuthRequired do:[:ex| ex username: 'squeak' password: 'squeak'].
	self assert: resp code = 401.

	[resp := WebClient httpGet: self localHostUrl, '/test/auth']
		on: WebAuthRequired do:[:ex| ex username: 'user' password: 'pass'].
	self assert: resp code = 200.
	self assert: resp content = 'ok'.
	self assert: (reqHeader beginsWith: 'Basic ').
! !

!WebClientServerTest methodsFor: 'tests - auth' stamp: 'ar 10/Feb/2012, 4:53:00 pm (UTC)'!
testDigestAuth
	"Test client and server handling of digest auth"

	| resp reqHeader |
	server addService: '/test/auth' action:[:req | 
		server authenticate: req realm: 'test' methods: #(digest) do:[
			reqHeader := req headerAt: 'Authorization'.
			req send200Response: 'ok'
		].
	].

	resp := WebClient new httpGet: self localHostUrl, '/test/auth'.
	self assert: resp code = 401.

	[resp := WebClient httpGet: self localHostUrl, '/test/auth']
		on: WebAuthRequired do:[:ex| ex username: 'squeak' password: 'squeak'].
	self assert: resp code = 401.

	[resp := WebClient httpGet: self localHostUrl, '/test/auth']
		on: WebAuthRequired do:[:ex| ex username: 'user' password: 'pass'].
	self assert: resp code = 200.
	self assert: resp content = 'ok'.
	self assert: (reqHeader beginsWith: 'Digest ').
! !

!WebClientServerTest methodsFor: 'tests - redirect' stamp: 'jmv 13/Apr/2023, 6:12:42 pm (UTC)'!
testAuthRedirectSession
	"Run a test for a full auth-redirect-cookie loop"

	| loginOK finalUrl finalFields firstRedirect client resp |
	server addService: '/login' action:[:req | 
		server authenticate: req realm: 'test' methods: #(digest) do:[ | id |
			loginOK := true.
			server sessionAt: (id := UUID new hex) put: ''.
			req send302Response: (req fields at: 'url' ifAbsent:['/']) 
				do:[:reply| reply setCookie: 'session' value: id path: '/']]].
	server addService: '/action' action:[:req | 
		(server sessionAt: (req cookieAt: 'session')) ifNil:[
			firstRedirect := true.
			req send302Response: '/login?url=', req rawUrl percentEscapeUrlField.
		] ifNotNil:[
			finalUrl := req url.
			finalFields := req fields.
			req send200Response: 'ok'.
		].
	].
	firstRedirect := loginOK := false.
	server passwordAt: 'squeak' realm: 'test' put: 'foo'.
	client := WebClient new.
	client username: 'squeak'; password: 'foo'.
	resp := client httpGet: self localHostUrl, '/action/foo/bar?string=hello&number=42'.

	self assert: resp code = 200.
	self assert: firstRedirect.
	self assert: loginOK.
	self assert: finalUrl = '/action/foo/bar'.
	self assert: finalFields size = 2.
	self assert: (finalFields at: 'string') = 'hello'.
	self assert: (finalFields at: 'number') = '42'.
! !

!WebClientServerTest methodsFor: 'tests - redirect' stamp: 'ar 10/Aug/2010, 12:23:00 pm (UTC)'!
testNo302Redirect
	"Ensure compliance with RFC 2616 rules prohibiting auto redirect 
	for 302/307 responses."

	| resp |
	server addService: '/302' action:[:req | 
		req send3xxResponse: '/bar' code: 302
	] methods: #('GET' 'PUT' 'POST' 'DELETE').
	server addService: '/307' action:[:req | 
		req send3xxResponse: '/bar' code: 307
	] methods: #('GET' 'PUT' 'POST' 'DELETE').
	server addService: '/bar' action:[:req | 
		req send200Response: 'redirect ok'
	] methods: #('GET' 'PUT' 'POST' 'DELETE').

	resp := WebClient httpGet: self localHostUrl, '/302'.
	self assert: resp code = 200.
	self assert: resp content = 'redirect ok'.

	resp := WebClient httpGet: self localHostUrl, '/307'.
	self assert: resp code = 200.
	self assert: resp content = 'redirect ok'.

	resp := WebClient httpPost: self localHostUrl, '/302' content: '' type: 'text/plain'.
	self assert: resp code = 302.
	resp := WebClient httpPost: self localHostUrl, '/307' content: '' type: 'text/plain'.
	self assert: resp code = 307.

	resp := WebClient httpPost: self localHostUrl, '/302' content: '' type: 'text/plain'.
	self assert: resp code = 302.
	resp := WebClient httpPost: self localHostUrl, '/307' content: '' type: 'text/plain'.
	self assert: resp code = 307.

	resp := WebClient httpPut: self localHostUrl, '/302' content: '' type: 'text/plain'.
	self assert: resp code = 302.
	resp := WebClient httpPut: self localHostUrl, '/307' content: '' type: 'text/plain'.
	self assert: resp code = 307.

	resp := WebClient httpDelete: self localHostUrl, '/302'.
	self assert: resp code = 302.
	resp := WebClient httpDelete: self localHostUrl, '/307'.
	self assert: resp code = 307.

! !

!WebClientServerTest methodsFor: 'tests - redirect' stamp: 'jmv 13/Apr/2023, 6:43:55 pm (UTC)'!
testPersistentAuthRedirectSession
	"Run a test for a full auth-redirect-cookie loop.
	Ensure that the connection is persistent for the entire loop."

	| loginOK finalUrl finalFields firstRedirect client resp url |
	server addService: '/login' action:[:req | 
		server authenticate: req realm: 'test' methods: #(digest) do:[ | id |
			loginOK := true.
			server sessionAt: (id := UUID new hex) put: ''.
			req send302Response: (req fields at: 'url' ifAbsent:['/'])
				do:[:reply| reply setCookie: 'session' value: id path: '/']]].
	server addService: '/action' action:[:req | 
		(server sessionAt: (req cookieAt: 'session')) ifNil:[
			firstRedirect := true.
			req send302Response: '/login?url=', req rawUrl percentEscapeUrlField.
		] ifNotNil:[
			finalUrl := req url.
			finalFields := req fields.
			req send200Response: 'ok'.
		].
	].
	firstRedirect := loginOK := false.
	server passwordAt: 'squeak' realm: 'test' put: 'foo'.

	client := WebClient new.
	client allowRedirect: false.
	url :=  self localHostUrl, '/action/foo/bar?string=hello&number=42'.
	[[resp := client httpGet: url] on: WebAuthRequired 
		do:[:ex| 	self assert: client == ex client.
				self assert: client isConnected.
				ex username: 'squeak' password: 'foo'.].
	resp code = 302] whileTrue:[
		self assert: client isConnected.
		url := resp headerAt: 'Location'.
	].
	self assert: client isConnected.
	self assert: resp code = 200.
	self assert: firstRedirect.
	self assert: loginOK.
	self assert: finalUrl = '/action/foo/bar'.
	self assert: finalFields size = 2.
	self assert: (finalFields at: 'string') = 'hello'.
	self assert: (finalFields at: 'number') = '42'.
! !

!WebClientServerTest methodsFor: 'tests - redirect' stamp: 'ar 7/May/2010, 11:32:00 pm (UTC)'!
testRedirect
	"Test client and server handling of redirects"

	| resp client |
	server addService: '/foo' action:[:req | 
		req send302Response: '/bar'
	].
	server addService: '/bar' action:[:req | 
		req send200Response: 'redirect ok'
	].

	client := WebClient new.
	resp := client httpGet: self localHostUrl, '/foo'.
	self assert: resp code = 200.
	self assert: resp content = 'redirect ok'.

	client allowRedirect: false.
	resp := client httpGet: self localHostUrl, '/foo'.
	self assert: resp code = 302.

	client allowRedirect: true.
	resp := client httpGet: self localHostUrl, '/foo'.
	self assert: resp code = 200.
	self assert: resp content = 'redirect ok'.
! !

!WebClientServerTest methodsFor: 'tests - redirect' stamp: 'ar 7/May/2010, 11:32:00 pm (UTC)'!
testRedirectLoop
	"Test client handling of redirect loops"

	| resp |
	server addService: '/foo' action:[:req | 
		req send302Response: '/bar'
	].
	server addService: '/bar' action:[:req | 
		req send302Response: '/foo'
	].

	resp := WebClient httpGet: self localHostUrl, '/foo'.
	self assert: resp code = 302.
! !

!WebClientServerTest methodsFor: 'tests - redirect' stamp: 'ar 7/May/2010, 11:33:00 pm (UTC)'!
testRedirectTrailingSlash
	"Special test to ensure that a redirect from /foo to /foo/ works"

	| resp client |
	server addService: '/foo' action:[:req | 
		req send302Response: '/foo/'
	].
	server addService: '/foo/' action:[:req | 
		req send200Response: 'redirect ok'
	].

	client := WebClient new.
	resp := client httpGet: self localHostUrl, '/foo'.
	self assert: resp code = 200.
	self assert: resp content = 'redirect ok'.
! !

!WebClientServerTest methodsFor: 'tests - chunked' stamp: 'ar 1/Sep/2010, 2:17:00 am (UTC)'!
testChunkedLoopback
	"Test HTTP loopback streaming using chunked transfer-encoding"

	| queue response |
	queue := SharedQueue new.
	server addService: '/recv' action:[:req |

		"The /recv service establishes the write-end for the server.
		In a real environment we would access protect the request
		and also pass a token to be used to link the incoming /send
		request from the client."

		req sendResponse: 200 chunked:[:writeEnd|
			| chunk |
			"There is no reason to wait for the client to send a request,
			the protocol is entirely freestyle. Send something just because
			we can"
			writeEnd nextChunkPut: 'Initial response'.
			"And from here on echo any incoming data"
			[chunk := queue next.
			chunk == nil] whileFalse:[writeEnd nextChunkPut: chunk].
			"And some final data"
			writeEnd nextChunkPut: 'Final response'.
		].
	] methods: #('GET'). "only allow GET requests"

	server addService: '/send' action:[:req |

		"The /send service establishes the read-end for the server.
		Simply read the chunks as they come in and stick them in
		our loopback queue to send them back to the client."

		| chunk |
		[chunk := req nextChunk.
		chunk == nil] whileFalse:[queue nextPut: chunk].
		queue nextPut: nil. "end conversation"
		req send200Response: 'ok'.
	] methods: #('POST'). "only allow POST requests"

	"Establish the server response stream"
	response := WebClient new httpGet: self localHostUrl, '/recv'.
	self assert: response code = 200.
	self assert: (response headerAt: 'Transfer-Encoding') = 'chunked'.
	self assert: response nextChunk equals: 'Initial response'.

	"Establish the client request stream"
	WebClient 
		httpPostChunked: self localHostUrl, '/send'
		content:[:request|
			"We've set up both ends, try our loopback server"
			request nextChunkPut: 'Hello World'.
			self assert: response nextChunk equals: 'Hello World'.
			request nextChunkPut: 'The answer is 42'.
			self assert: response nextChunk equals: 'The answer is 42'.
		] type: nil.

	self assert: response nextChunk equals: 'Final response'.
	self assert: response nextChunk equals: nil.
! !

!WebClientServerTest methodsFor: 'tests - chunked' stamp: 'ar 1/Sep/2010, 1:07:00 am (UTC)'!
testChunkedRequest
	"Test HTTP post using chunked transfer-encoding"

	| resp request |
	server addService: '/test' action:[:req | 
		request := req.
		req send200Response: req content].

	resp := WebClient 
				httpPostChunked: self localHostUrl, '/test' 
				content:[:req|
					req nextChunkPut: 'Hello'.
					req nextChunkPut: 'World'.
					req nextChunkPut: 'Dude'.
				] type: nil.

	self assert: resp code = 200.
	self assert: resp content = 'HelloWorldDude'.
	self assert: (request headerAt: 'Transfer-Encoding') = 'chunked'! !

!WebClientServerTest methodsFor: 'tests - chunked' stamp: 'ar 1/Sep/2010, 1:17:00 am (UTC)'!
testChunkedResponse
	"Test HTTP response using chunked transfer-encoding"

	| resp |
	server addService: '/test' action:[:req | 
		req sendResponse: 200 chunked:[:response|
			response nextChunkPut: 'Hello'.
			response nextChunkPut: 'World'.
			response nextChunkPut: 'Dude'.
		].
	].

	resp := WebClient httpGet: self localHostUrl, '/test'.
	self assert: resp code = 200.
	self assert: resp content = 'HelloWorldDude'.
	self assert: (resp headerAt: 'Transfer-Encoding') = 'chunked'.! !

!WebClientServerTest methodsFor: 'tests - cookies' stamp: 'ar 5/Aug/2010, 10:28:00 pm (UTC)'!
testCookieDomainRules
	"Test cookie domain rules"

	"Request host matches domain"
	self assert: (WebClient new 
			acceptCookie: (WebCookie new domain: 'www.domain.com') 
			host: 'www.domain.com' 
			path: '/').

	"Request host matches subdomain"
	self assert: (WebClient new 
			acceptCookie: (WebCookie new domain: '.domain.com') 
			host: 'www.domain.com' 
			path: '/').

	"Request host does not match domain"
	self deny: (WebClient new 
			acceptCookie: (WebCookie new domain: 'www.domain.com') 
			host: 'ftp.domain.com' 
			path: '/').

	"Request host does not match subdomain"
	self deny: (WebClient new 
			acceptCookie: (WebCookie new domain: '.domain.com') 
			host: 'www.someother.org' 
			path: '/').

	"Request host has an extra subdomain"
	self deny: (WebClient new 
			acceptCookie: (WebCookie new domain: '.domain.com') 
			host: 'foo.bar.domain.com' 
			path: '/').
! !

!WebClientServerTest methodsFor: 'tests - cookies' stamp: 'ar 21/Aug/2011, 2:36:00 pm (UTC)'!
testCookieExpiryParsing
	"Test parsing of cookie expiry dates"

	| exp a b |
	exp := DateAndTime date: Date today time: Time now.
	a := WebCookie new.
	a name: 'test'.
	a expiry: exp.
	b := WebCookie new readFrom: a asString readStream.
	self assert: b expiry = exp asUTC.

	b := WebCookie new readFrom: (a asString copyReplaceAll: '-' with: ' ') readStream.
	self assert: b expiry = exp asUTC.
! !

!WebClientServerTest methodsFor: 'tests - cookies' stamp: 'jmv 26/Jun/2017, 10:41:44 pm (UTC)'!
testCookieParsing
	"Test client and server handling of cookies"

	| resp client |
	"Sends the testcookie back if it's set"
	server addService: '/' action:[:req |
		req send200Response:(String streamContents:[:s|
			req cookiesDo:[:key :val| s nextPutAll: key, '=', val; cr].
		]).
	].

	client := WebClient new.
	resp := client httpGet: self localHostUrl,'/cookieA' do:[:req|
		req headerAt: 'Cookie' put: 'foo=bar; key=value, x=32, y=55'.
	].
	resp content; close.
	self assert: resp code = 200.
	self assert: resp content 
		equals: 	'foo=bar', String crString,
				'key=value', String crString,
				'x=32', String crString,
				'y=55', String crString.

	client := WebClient new.
	resp := client httpGet: self localHostUrl,'/cookieA' do:[:req|
		req addHeader: 'Cookie' value: 'foo=bar'.
		req addHeader: 'Cookie' value: 'key=value'.
		req addHeader: 'Cookie' value: 'x=32'.
		req addHeader: 'Cookie' value: 'y=55'.
	].
	resp content; close.
	self assert: resp code = 200.
	self assert: resp content 
		equals: 	'foo=bar', String crString,
				'key=value', String crString,
				'x=32', String crString,
				'y=55', String crString.! !

!WebClientServerTest methodsFor: 'tests - cookies' stamp: 'ar 5/Aug/2010, 10:36:00 pm (UTC)'!
testCookies
	"Test client and server handling of cookies"

	| resp client |
	"Sends the testcookie back if it's set"
	server addService: '/' action:[:req | 
		req send200Response: (req cookieAt: 'testcookie').
	].

	"Sets the cookie"
	server addService: '/cookie/set' action:[:req | 
		req send200Response: 'ok' contentType: 'text/plain' 
			do:[:reply| reply setCookie: 'testcookie' value: '123' path: '/cookie']].

	client := WebClient new.
	resp := client httpGet: self localHostUrl, '/cookie/set'.
	self assert: resp code = 200.
	self assert: resp content = 'ok'.
	self assert: (resp setCookieAt: 'testcookie') value = '123'.

	resp := client httpGet: self localHostUrl, '/cookie/test'.
	self assert: resp code = 200.
	self assert: resp content = '123'.

	resp := client httpGet: self localHostUrl, '/nocookie/test'.
	self assert: resp code = 200.
	self assert: resp content = ''.
! !

!WebClientServerTest methodsFor: 'tests - cookies' stamp: 'ar 5/Aug/2010, 10:36:00 pm (UTC)'!
testDuplicateCookies
	"Tests deleting cookies in WebClient"

	| resp client |
	"Sends the testcookie back if it's set"
	server addService: '/' action:[:req | 
		req send200Response: (req headersAt: 'cookie') size asString.
	].

	"Sets the cookie"
	server addService: '/cookie/set' action:[:req | 
		req send200Response: 'ok' contentType: 'text/plain' 
			do:[:reply| reply setCookie: 'testcookie' value: '123' path: '/cookie']].

	client := WebClient new.
	resp := client httpGet: self localHostUrl, '/cookie/set'.
	self assert: resp code = 200.
	self assert: resp content = 'ok'.
	self assert: (resp setCookieAt: 'testcookie') value = '123'.

	resp := client httpGet: self localHostUrl, '/cookie/set'.
	resp := client httpGet: self localHostUrl, '/cookie/set'.

	resp := client httpGet: self localHostUrl, '/cookie/test'.
	self assert: resp code = 200.
	self assert: resp content = '1'.
! !

!WebClientServerTest methodsFor: 'tests - cookies' stamp: 'ar 11/May/2010, 11:42:00 pm (UTC)'!
testInvalidCookies
	"Test client and server handling of cookies"

	| resp client |
	"Sends the testcookie back if it's set"
	server addService: '/' action:[:req | 
		req send200Response: (req cookieAt: 'testcookie').
	].

	"Sets the cookie"
	server addService: '/setcookie' action:[:req | | domain path expires secure |
		domain := req fields at: 'domain' ifAbsent:[nil].
		path := req fields at: 'path' ifAbsent:[nil].
		expires := req fields at: 'expires' ifAbsent:[nil].
		secure := req fields at: 'secure' ifAbsent:['false'].
		req send200Response: 'ok' contentType: 'text/plain'  do:[:reply| 
			reply setCookie: 'testcookie' value: '123' path: path 
				expires: expires domain: domain secure: secure = 'true'.
		]
	].

	server addService: '/clearcookie' action:[:req |
		req send200Response: 'ok' contentType: 'text/plain'  do:[:reply| 
			reply setCookie: 'testcookie' value: '123' path: '/' 
				expires: DateAndTime new domain: nil secure: false.
		]
	].

	client := WebClient new.
	resp := client httpGet: self localHostUrl, '/setcookie?path=/'.
	self assert: resp code = 200.
	self assert: resp content = 'ok'.
	self assert: (resp setCookieAt: 'testcookie') value = '123'.
	resp := client httpGet: self localHostUrl, '/'.
	self assert: resp code = 200.
	self assert: resp content = '123'.

	resp := client httpGet: self localHostUrl, '/clearcookie'.
	self assert: resp code = 200.
	resp := client httpGet: self localHostUrl, '/'.
	self assert: resp code = 200.
	self deny: resp content = '123'.

	client := WebClient new.
	resp := client httpGet: self localHostUrl, '/setcookie?domain=.foo.com'.
	self assert: resp code = 200.
	self assert: resp content = 'ok'.
	self assert: (resp setCookieAt: 'testcookie') value = '123'.

	resp := client httpGet: self localHostUrl, '/'.
	self assert: resp code = 200.
	self deny: resp content = '123'.

	client := WebClient new.
	resp := client httpGet: self localHostUrl, '/setcookie?domain=.com'.
	self assert: resp code = 200.
	self assert: resp content = 'ok'.
	self assert: (resp setCookieAt: 'testcookie') value = '123'.
	resp := client httpGet: self localHostUrl, '/'.
	self assert: resp code = 200.
	self deny: resp content = '123'.

	client := WebClient new.
	resp := client httpGet: self localHostUrl, '/setcookie?secure=true'.
	self assert: resp code = 200.
	self assert: resp content = 'ok'.
	self assert: (resp setCookieAt: 'testcookie') value = '123'.
	resp := client httpGet: self localHostUrl, '/'.
	self assert: resp code = 200.
	self deny: resp content = '123'.
! !

!WebClientServerTest methodsFor: 'tests - websockets' stamp: 'ar 20/Jul/2010, 11:38:00 pm (UTC)'!
testDecodeWebSocketKey
	"Ensure that decoding the Sec-WebSocket-Key fields works properly."

	| key1 key2 data |
	key1 := 155712099.
	key2 := 173347027.
	data := 'Tm[K T2u'.

	self assert: (WebUtils extractWebSocketKey: '18x 6]8vM;54 *(5:  {   U1]8  z [  8') = key1.
	self assert: (WebUtils extractWebSocketKey: '1_ tx7X d  <  nw  334J702) 7]o}` 0') = key2.

	self assert: (WebUtils webSocketHandshake: key1 with: key2 with: data) asString = 'fQJ,fN/4F4!!~K~MH'.! !

!WebClientServerTest methodsFor: 'tests - websockets' stamp: 'ar 26/Sep/2011, 1:29:00 pm (UTC)'!
testWebSocketHash07
	"self run: #testWebSocketHash07"
	"From http://tools.ietf.org/html/draft-ietf-hybi-thewebsocketprotocol-07"

	| hash key |
	key := 'dGhlIHNhbXBsZSBub25jZQ=='.
	hash := WebUtils webSocketHash07: key.
	self assert: hash = 's3pPLMBiTxaQ9kYGzzhZRbK+xOo='.! !

!WebClientServerTest methodsFor: 'tests - websockets' stamp: 'ar 26/Sep/2011, 3:07:00 pm (UTC)'!
testWebSockets
	"Test the WebSocket interface"

	self testWebSockets:[
		WebClient webSocketTo: self localHostUrl,'/websockets'.
	].
! !

!WebClientServerTest methodsFor: 'tests - websockets' stamp: 'schorsch 10/Dec/2026, 4:57:03 pm (UTC)'!
testWebSockets: aBlock
	"Test the WebSocket interface"

	| sema cws resp sws |

	server addService: '/websockets' action:[:req |
		sws := req asWebSocket.
		sws onError:[:ex| 
			Transcript cr; show: ex description.
			Transcript cr; show: ex signalerContext longStack.
		].
		sws onMessage:[:sdata| sws send: 'Response: ', sdata].
		sws run.
	].

	sema := Semaphore new.
	cws := aBlock value.
	cws onMessage:[:cdata| resp := cdata. sema signal].
	cws onClose:[resp := nil. sema signal].
	cws fork.

	cws send: 'Testing, one, two'.
	sema wait.
	self assert: (resp = 'Response: Testing, one, two').

	cws close.
	sema wait.
	self assert: (resp = nil).
! !

!WebClientServerTest methodsFor: 'tests - websockets' stamp: 'ar 26/Sep/2011, 3:07:00 pm (UTC)'!
testWebSockets00
	"Test the WebSocket interface"

	self testWebSockets:[
		WebClient webSocket00: self localHostUrl,'/websockets' protocol: 'sample'
	].
! !

!WebClientServerTest methodsFor: 'tests - websockets' stamp: 'ar 26/Sep/2011, 3:07:00 pm (UTC)'!
testWebSockets07
	"Test the WebSocket interface"

	self testWebSockets:[
		WebClient webSocket07: self localHostUrl,'/websockets' protocol: 'sample'
	].
! !

!WebClientServerTest methodsFor: 'tests - websockets' stamp: 'ar 17/Nov/2011, 8:28:00 pm (UTC)'!
testWebSockets07ControlDecode
	"Tests from section 4.7 of the WebSockets spec"

	| ws ping pong |
	ws := WebSocket07 new.
	ws onPing:[:msg| ping := msg asString].
	ws onPong:[:msg| pong := msg asString].

	ping := pong := nil.
	ws readFrameFrom:
		#[16r89 16r05 16r48 16r65 16r6C 16r6C 16r6F] readStream.
		"contains a body of 'Hello', but the contents of the body are arbitrary)"
	self assert: ping = 'Hello'.
	self assert: pong = nil.

	ping := pong := nil.
	ws readFrameFrom:
		#[16r8A 16r05 16r48 16r65 16r6C 16r6C 16r6F] readStream.
		"contains a body of 'Hello', matching the body of the ping)"
	self assert: ping = nil.
	self assert: pong = 'Hello'.
! !

!WebClientServerTest methodsFor: 'tests - websockets' stamp: 'jmv 26/Jun/2017, 10:39:28 pm (UTC)'!
testWebSockets07ControlInterleave
	"Test the WebSocket 07 control interleave"

	| sema cws resp ping pong |
	ping := 'Hello Ping'.
	server addService: '/websockets' action:[:req | | sws |
		sws := req asWebSocket.
		sws onMessage:[:sdata| sws send: sdata].
		sws onPing:[:sdata| sws pong: sdata].
		sws onError:[:ex| 
			Transcript cr; show: ex description.
			Transcript cr; show: ex signalerContext longStack.
		].
		sws run.
	].

	sema := Semaphore new.
	cws := WebClient webSocket07: self localHostUrl,'/websockets' protocol: nil.
	cws onMessage:[:cdata| resp := cdata. sema signal].
	cws onPong:[:cdata| pong := cdata asString. sema signal.].
	cws fork.

	cws send: 'Ûber-cool'.
	sema wait.
	self assert: (resp = 'Ûber-cool').

	cws firstFragment: 'First,'.
	cws nextFragment: 'Next,'.
	cws lastFragment: 'Last.'.
	sema wait.
	self assert: (resp = 'First,Next,Last.').
	self deny: sema isSignaled.

	resp := nil.
	cws firstFragment: 'First,'.
	cws ping: ping.
	sema wait.

	self assert: ping = pong. "i.e., roundtrip finished"
	self assert: resp == nil. "i.e., fragment not delivered yet"
	self deny: sema isSignaled.

	cws nextFragment: 'Next,'.
	cws lastFragment: 'Last.'.
	sema wait.
	self assert: (resp = 'First,Next,Last.').


	cws close.! !

!WebClientServerTest methodsFor: 'tests - websockets' stamp: 'ar 17/Nov/2011, 8:23:00 pm (UTC)'!
testWebSockets07DataDecode
	"Tests from section 4.7 of the WebSockets spec"

	| data ws |
	ws := WebSocket07 new.
	ws onMessage:[:msg| data := msg].
	"A single-frame unmasked text message"
	data := nil.
	ws readFrameFrom: 
		#[16r81 16r05 16r48 16r65 16r6C 16r6C 16r6F] readStream.
	self assert: data = 'Hello'.

	"A single-frame masked text message"
	data := nil.
	ws readFrameFrom:
		#[16r81 16r85 16r37 16rFA 16r21 16r3D 16r7F 16r9F 16r4D 16r51 16r58] readStream.
	self assert: data = 'Hello'.

	"A fragmented unmasked text message"
	data := nil.	
	ws readFrameFrom: 
		#[16r01 16r03 16r48 16r65 16r6C] readStream. "contains 'Hel'"
	self assert: data = nil.
	ws readFrameFrom:
		#[16r80 16r02 16r6C 16r6F] readStream. "contains 'lo'"
	self assert: data = 'Hello'.
! !

!WebClientServerTest methodsFor: 'tests - websockets' stamp: 'ar 27/Sep/2011, 4:48:00 pm (UTC)'!
testWebSockets07NoMask
	"Test the WebSocket interface"

	self testWebSockets:[
		(WebClient webSocket07: self localHostUrl,'/websockets' protocol: 'sample')
			masking: false;
			yourself].
! !

!WebClientServerTest methodsFor: 'tests - websockets' stamp: 'ar 26/Sep/2011, 3:07:00 pm (UTC)'!
testWebSockets68
	"Test the WebSocket interface"

	self testWebSockets:[
		WebClient webSocket68: self localHostUrl,'/websockets' protocol: 'sample'.
	].
! !

!WebClientServerTest methodsFor: 'tests - websockets' stamp: 'jmv 26/Jun/2017, 10:39:38 pm (UTC)'!
testWebSocketsFraming
	"Test the WebSocket 00 framing"

	| sema cws resp frameType |
	server addService: '/websockets' action:[:req | | sws |
		sws := req asWebSocket.
		sws onMessage:[:sdata :type| sws send: sdata type: type].
		sws onError:[:ex| 
			Transcript cr; show: ex description.
			Transcript cr; show: ex signalerContext longStack.
		].
		sws run.
	].

	sema := Semaphore new.
	cws := WebClient webSocket00: self localHostUrl,'/websockets' protocol: nil.
	cws onMessage:[:cdata :type| resp := cdata. frameType := type. sema signal].
	cws onClose:[resp := nil. frameType := 255. sema signal].
	cws fork.

	cws send: 'Ûber-cool'.
	sema wait.
	self assert: (resp = 'Ûber-cool').
	self assert: (frameType = 0).

	cws send: 'Ûber-funny' type: 15.
	sema wait.
	self assert: (resp = 'Ûber-funny').
	self assert: (frameType = 15).

	cws send: (String new: 100) type: 0.
	sema wait.
	self assert: (resp = (String new: 100)).
	self assert: (frameType = 0).

	cws send: (ByteArray new: 100) type: 130.
	sema wait.
	self assert: (resp = (ByteArray new: 100)).
	self assert: (frameType = 130).

	cws close.
	sema wait.
	self assert: (resp = nil).
	self assert: (frameType = 255).! !

!WebClientServerTest methodsFor: 'tests - misc' stamp: 'ar 7/May/2010, 11:30:00 pm (UTC)'!
testDefault404
	"Test that a new server responds with 404 to anything"

	| resp |
	resp := WebClient httpGet: self localHostUrl.
	self assert: resp code = 404.
! !

!WebClientServerTest methodsFor: 'tests - misc' stamp: 'ar 1/Jun/2010, 11:22:00 pm (UTC)'!
testHtmlSubmit
	"Ensure that we have round-trip conversion for html submit"

	| fieldDict fieldList |
	fieldDict := Dictionary newFromPairs: {'foo'. 123. 'bar'. 'yoho'}.
	fieldList := {'foo' -> 123. 'bar' -> 'yoho'}.
	self testHtmlSubmitUsing: fieldDict.
	self testHtmlSubmitUsing: fieldList.! !

!WebClientServerTest methodsFor: 'tests - misc' stamp: 'jmv 10/Jan/2023, 5:48:27 pm (UTC)'!
testHtmlSubmitUsing: fields
	"Ensure that we have round-trip conversion for html submit"

	| resp |
	server addService: '/fields' action:[:req | 
		req send200Response: (String streamContents:[:s|
			req fields keys asArray sort do:[:key | s cr; nextPutAll: key,'=', (req fields at: key)].
		]).
	].
	resp := WebClient htmlSubmit: (self localHostUrl, '/fields') fields: fields.
	self assert: resp code = 200.
	self assert: resp content = ('
bar=yoho
foo=123' withLineEndings: String crString).

	resp := WebClient htmlSubmit: (self localHostUrl, '/fields') fields: fields method: 'POST'.
	self assert: resp code = 200.
	self assert: resp content = ('
bar=yoho
foo=123'withLineEndings: String crString).! !

!WebClientServerTest methodsFor: 'tests - misc' stamp: 'dtl 17/Jul/2012, 10:40:00 pm (UTC)'!
testListenOnInterface
	"Test that listening on a particular interface listens only on that interface"

	| localHostAddr resp localHostName client |
	server destroy.		"kill old server"

	localHostAddr := NetNameResolver localHostAddress.
	localHostAddr asByteArray = #(127 0 0 1) asByteArray ifTrue:[^self]. "skip test"

	localHostName := NetNameResolver stringFromAddress: localHostAddr.

	server := WebServer new listenOn: self port interface: localHostAddr.
	server addService: '/' action:[:req| req send200Response: 'ok'].

	client := WebClient new.
	client timeout: 1.
	self should:[resp := client httpGet: self localHostUrl, '/test'] raise: Error.

	resp := client httpGet: 'http://', localHostName, ':', self port asString, '/test'.
	self assert: resp code = 200.
	self assert: resp content = 'ok'.
! !

!WebClientServerTest methodsFor: 'tests - misc' stamp: 'jmv 26/Jun/2017, 11:00:44 pm (UTC)'!
testLogging200
	"Test logging a regular 200 a-ok response"

	| resp client log |
	server addService: '/test' action:[:req | req send200Response: 'ok'].
	server accessLog: String new writeStream.

	client := WebClient new.
	client accessLog: String new writeStream.
	[resp := client httpGet: self localHostUrl, '/test'] ensure:[client close].

	self assert: resp code = 200.

	log := server accessLog contents.
	self assert: ('127.0.0.1 - - [*] "GET /test HTTP/1.1" 200 2', String newLineString match: log).

	log := client accessLog contents.
	self assert: ('localhost - - [*] "GET /test HTTP/1.1" 200 2', String newLineString match: log).
! !

!WebClientServerTest methodsFor: 'tests - misc' stamp: 'jmv 26/Jun/2017, 11:01:17 pm (UTC)'!
testLogging404
	"Test logging a 404 response"

	| resp client log |
	server accessLog: String new writeStream.
	client := WebClient new.
	client accessLog: String new writeStream.
	[resp := client httpGet: self localHostUrl] ensure:[client close].

	self assert: resp code = 404.

	log := server accessLog contents.
	self assert: ('127.0.0.1 - - [*] "GET / HTTP/1.1" 404 145', String newLineString match: log).

	log := client accessLog contents.
	self assert: ('localhost - - [*] "GET / HTTP/1.1" 404 145', String newLineString match: log).
! !

!WebClientServerTest methodsFor: 'tests - misc' stamp: 'ar 7/May/2010, 11:32:00 pm (UTC)'!
testNestedAction
	"Test handling of nested actions"

	| resp |
	server addService: '/test' action:[:req | req send200Response: 'ok'].
	server addService: '/test/42' action:[:req | req send200Response: '42'].

	resp := WebClient httpGet: self localHostUrl, '/test'.
	self assert: resp code = 200.
	self assert: resp content = 'ok'.

	resp := WebClient httpGet: self localHostUrl, '/test/42'.
	self assert: resp code = 200.
	self assert: resp content = '42'.

	resp := WebClient httpGet: self localHostUrl, '/test/43'.
	self assert: resp code = 200.
	self assert: resp content = 'ok'.
! !

!WebClientServerTest methodsFor: 'tests - misc' stamp: 'ar 25/Aug/2010, 12:42:00 am (UTC)'!
testResponseUrl
	"Tests that the response url is pointing to the final location"

	| resp client |
	server addService: '/foo' action:[:req | 
		req send302Response: '/bar'
	].
	server addService: '/bar' action:[:req | 
		req send200Response: 'redirect ok'
	].

	client := WebClient new.
	resp := client httpGet: self localHostUrl, '/foo'.
	self assert: resp code = 200.
	self assert: resp url = (self localHostUrl, '/bar').

	client := WebClient new.
	client allowRedirect: false.
	resp := client httpGet: self localHostUrl, '/foo'.
	self assert: resp code = 302.
	self assert: resp url = (self localHostUrl, '/foo').
! !

!WebClientServerTest methodsFor: 'tests - misc' stamp: 'ar 19/Nov/2011, 9:20:00 pm (UTC)'!
testServerDestroy
	"Tests that connections get nuked when server gets killed"
	
	| client resp |
	server addService: '/test' action:[:req | req send200Response: 'ok'].
	client := WebClient new.
	resp := client httpGet: self localHostUrl, '/test'.

	self assert: resp code = 200.
	self assert: resp content = 'ok'.
	self assert: client isConnected.
	self assert: server connections size = 1.

	server destroy.

	"Depending on OS the signal may not be delivered synchronously
	and raise ConnectionClosed in the (signaling) peek. Give it a bit of 
	time to deal with the close."
	(Delay forMilliseconds: 100) wait.

	"Make stream non-blocking otherwise peek can blow up in our face"
	resp contentStream shouldSignal: false.
	self assert: resp contentStream peek == nil.
	self deny: client isConnected
! !

!WebClientServerTest methodsFor: 'tests - misc' stamp: 'ar 7/May/2010, 11:33:00 pm (UTC)'!
testServerError
	"Test server handling of errors"

	| resp |
	server addService: '/test' action:[:req | self error: 'boom'].

	resp := WebClient httpGet: self localHostUrl, '/test'.
	self assert: resp code = 500.
! !

!WebClientServerTest methodsFor: 'tests - misc' stamp: 'ar 2/Nov/2010, 12:09:00 am (UTC)'!
testServerRegistry
	"Ensure that the WebServer registry functions as intended"

	| serverA serverB |
	["Create a new server"
	serverA := WebServer forUrl: 'http://foo.bar.com'.
	serverA listenOn: self port+1.
	self assert: serverA notNil.
	self assert: serverA isRunning.

	"Look it up again"
	serverB := WebServer forUrl: 'http://foo.bar.com'.
	self assert: serverA == serverB.

	"Override with a new one (should shutdown serverA)"
	serverB := WebServer newForUrl: 'http://foo.bar.com'.
	self deny: serverA == serverB.
	self deny: serverA isRunning.

	"Destroy (should de-register serverB)"
	serverB destroy.
	self assert: (WebServer forUrl: 'http://foo.bar.com' ifAbsent:[nil]) == nil
	] ensure:[
		serverA ifNotNil:[serverA destroy].
		serverB ifNotNil:[serverB destroy].
	].! !

!WebClientServerTest methodsFor: 'tests - misc' stamp: 'ar 15/Jun/2010, 12:06:00 am (UTC)'!
testSimpleServerAction
	"Test client and server handling simple defaults"

	| resp srvr |
	server addService: '/test' action:[:req |
		srvr := req server.
		req send200Response: 'ok'].

	resp := WebClient httpGet: self localHostUrl, '/test'.
	self assert: srvr notNil.
	self assert: resp code = 200.
	self assert: resp content = 'ok'.
! !

!WebClientServerTest methodsFor: 'tests - misc' stamp: 'ar 7/May/2010, 11:33:00 pm (UTC)'!
testStreaming
	"Run a test for a full auth-redirect-cookie loop"

	| resp amount stream |
	amount := 128*1024.
	server addService: '/streaming' action:[:req|
		req stream200Response: (String new: amount) readStream size: amount.
	].
	resp := WebClient httpGet: self localHostUrl, '/streaming'.
	self assert: resp isSuccess.
	stream := WriteStream on: String new.
	resp streamTo: stream size: resp contentLength progress: nil.
	self assert: stream position = amount.
! !

!WebClientServerTest methodsFor: 'tests - misc' stamp: 'ar 19/Jun/2010, 3:05:00 am (UTC)'!
testTransientPostContent
	"Ensure that WebRequest>>content doesn't close the socket 
	when used in a transient post request"

	| resp client |
	server addService: '/test' action:[:req |
		req send200Response: req content].

	client := WebClient new.
	resp := client httpPost: self localHostUrl, '/test' content:'hello' type: nil do:[:req|
		req protocol: 'HTTP/1.0'
	].
	self assert: resp code = 200.
	self assert: resp content = 'hello'.
! !

!WebClientServerTest methodsFor: 'tests - misc' stamp: 'jmv 13/Apr/2023, 6:25:43 pm (UTC)'!
testUrlEncoding
	"Test the default URL encoding behavior"

	| resp |
	server addService: '/hello world' action:[:req|
		req send200Response: 'ok' ].

	resp := WebClient httpGet: self localHostUrl, '/hello%20world'.
	self assert: resp code = 200.
	self assert: resp content = 'ok'.

	resp := WebClient httpGet: (self localHostUrl, '/hello world') percentEscapeUrl.
	self assert: resp code = 200.
	self assert: resp content = 'ok'.

	resp := WebClient httpGet: self localHostUrl, '/hello world'.
	self assert: resp code = 200.
	self assert: resp content = 'ok'.! !

!WebClientServerTest methodsFor: 'tests - misc' stamp: 'jmv 13/Apr/2023, 6:26:29 pm (UTC)'!
testUrlEncodingUnicode
	"Test the default URL encoding behavior with Unicode characters.
	Original example is
	'https://www.example.com/düsseldorf?neighbourhood=Lörick'
	"
	| resp |
	server addService: '/düsseldorf' action:[:req|
		req send200Response: 'ok' ].

	resp := WebClient httpGet: self localHostUrl, '/d%C3%BCsseldorf?neighbourhood=L%C3%B6rick'.
	self assert: resp code = 200.
	self assert: resp content = 'ok'.

	resp := WebClient httpGet: (self localHostUrl, '/düsseldorf?neighbourhood=Lörick') percentEscapeUrl.
	self assert: resp code = 200.
	self assert: resp content = 'ok'.

	resp := WebClient httpGet: self localHostUrl, '/düsseldorf?neighbourhood=Lörick'.
	self assert: resp code = 200.
	self assert: resp content = 'ok'.! !

!WebClientServerTest methodsFor: 'tests - fields' stamp: 'jmv 10/Jan/2023, 5:45:36 pm (UTC)'!
testGetFields
	"Test client and server handling simple fields"

	| resp |
	server addService: '/fields' action:[:req | 
		req send200Response: (String streamContents:[:s|
			req fields keys asArray sort do:[:key | s cr; nextPutAll: key,'=', (req fields at: key)].
		]).
	].

	resp := WebClient httpGet: self localHostUrl, '/fields?foo=123&bar=yoho'.
	self assert: resp code = 200.
	self assert: resp content = ('
bar=yoho
foo=123' withLineEndings: String crString).! !

!WebClientServerTest methodsFor: 'tests - fields' stamp: 'jmv 10/Jan/2023, 5:45:02 pm (UTC)'!
testMultipartFields
	"Test client and server handling multipart/form-data fields"

	| resp |
	server addService: '/fields' action:[:req | 
		req send200Response: (String streamContents:[:s|
			req fields keys asArray sort do:[:key | s cr; nextPutAll: key,'=', (req fields at: key)].
		]).
	].

	resp := WebClient httpPost: self localHostUrl,'/fields'  multipartFields: {
		'foo' -> 123.
		'bar' -> 'yoho'.
	}.
	self assert: resp code = 200.
	self assert: resp content = ('
bar=yoho
foo=123' withLineEndings: String crString).
! !

!WebClientServerTest methodsFor: 'tests - fields' stamp: 'jmv 10/Jan/2023, 5:45:26 pm (UTC)'!
testPostFields
	"Test client and server handling fields in url-encoded encoded post requests"

	| resp |
	server addService: '/fields' action:[:req | 
		req send200Response: (String streamContents:[:s|
			req fields keys asArray sort do:[:key | s cr; nextPutAll: key,'=', (req fields at: key)].
		]).
	].

	resp := WebClient httpPost: self localHostUrl, '/fields' 
				content: 'foo=123&bar=yoho'
				type: 'application/x-www-form-urlencoded'.
	self assert: resp code = 200.
	self assert: resp content = ('
bar=yoho
foo=123' withLineEndings: String crString).
! !

!WebClientServerTest methodsFor: 'tests - methods' stamp: 'ar 11/May/2010, 11:42:00 pm (UTC)'!
testHttpDelete
	"Test for handling a DELETE request"

	| resp |
	server addService: '/nodelete' action:[:req | 
		req send200Response: 'ok'.
	].
	server addService: '/delete' action:[:req | 
		req send200Response: req method.
	] methods: {'GET'. 'PUT'. 'DELETE'}.

	resp := WebClient httpGet: self localHostUrl, '/nodelete'.
	self assert: resp code = 200.
	resp := WebClient httpDelete: self localHostUrl, '/nodelete'.
	self assert: resp code = 405.

	resp := WebClient httpGet: self localHostUrl, '/delete'.
	self assert: resp code = 200.
	resp := WebClient httpDelete: self localHostUrl, '/delete'.
	self assert: resp code = 200.

	resp := WebClient httpPost: self localHostUrl, '/delete' content:'' type: nil.
	self assert: resp code = 405.
! !

!WebClientServerTest methodsFor: 'tests - methods' stamp: 'ar 6/Aug/2010, 1:32:00 am (UTC)'!
testHttpHead
	"Test for handling a HEAD request"

	| resp |
	server addService: '/foo' action:[:req | 
		req send302Response: '/bar'
	].
	server addService: '/bar' action:[:req | 
		req send200Response: 'ok'
	].

	resp := WebClient httpHead: self localHostUrl, '/bar'.
	self assert: resp code = 200.
	self assert: resp content = ''.
	self deny: resp contentStream isDataAvailable..

	resp := WebClient httpHead: self localHostUrl, '/foo'.
	self assert: resp code = 200.
	self assert: resp content = ''.
! !

!WebClientServerTest methodsFor: 'tests - methods' stamp: 'ar 11/May/2010, 11:42:00 pm (UTC)'!
testHttpOptions
	"Test for handling the OPTIONS request"

	| resp |
	server addService: '/delete' action:[:req | 
		req send200Response: req method.
	] methods: {'GET'. 'PUT'. 'DELETE'}.

	resp := WebClient httpOptions: self localHostUrl, '/*'.
	self assert: resp code = 200.
	self assert: resp content = ''.
	self assert: (resp headerAt: 'allow') = 'HEAD,TRACE,OPTIONS,GET,POST'.

	resp := WebClient httpOptions: self localHostUrl, '/delete'.
	self assert: resp code = 200.
	self assert: resp content = ''.
	self assert: (resp headerAt: 'allow') = 'HEAD,TRACE,OPTIONS,GET,PUT,DELETE'.! !

!WebClientServerTest methodsFor: 'tests - methods' stamp: 'jmv 26/Jun/2017, 10:25:31 pm (UTC)'!
testHttpTrace
	"Test for handling the TRACE request"

	| resp |
	resp := WebClient httpTrace: self localHostUrl, '/bar'.
	self assert: resp code = 200.
	self assert: resp contentType = 'message/http'.
	self assert: resp content =
		( 'TRACE /bar HTTP/1.1', String crlfString,
		'user-agent: ', WebClient new userAgent, String crlfString,
		'host: localhost:', self port printString, String crlfString, String crlfString	)! !

!WebClientServerTest methodsFor: 'tests - https' stamp: 'ar 21/Jul/2010, 11:59:00 pm (UTC)'!
testSchemeHandling
	"Ensure that we handle only http and https schemes"

	self shouldnt:[WebClient httpGet: 'http://localhost:', self port asString] raise: Error.
	self should:[WebClient httpGet: 'ftp://localhost:', self port asString] raise: Error.

! !

!WebSocket13IntegrationTest methodsFor: 'setUp/tearDown' stamp: 'schorsch 10/Dec/2026, 8:35:34 am (UTC)'!
setUp

	super setUp.

	port := 20000 + (10000 atRandom).
	server := WebServer new.
	server listenOn: port! !

!WebSocket13IntegrationTest methodsFor: 'setUp/tearDown' stamp: 'schorsch 10/Dec/2026, 8:35:53 am (UTC)'!
tearDown
	
	[ clientWs ifNotNil: [ clientWs close ] ] on: Error do: [ :ex | ].
	[ serverWs ifNotNil: [ serverWs close ] ] on: Error do: [ :ex | ].
	[ server ifNotNil: [ server destroy ] ] on: Error do: [ :ex | ].
	
	super tearDown! !

!WebSocket13IntegrationTest methodsFor: 'tests - end to end' stamp: 'schorsch 11/Dec/2026, 12:34:27 pm (UTC)'!
testEchoTextAndBinaryOverLocalhost
	"Tests a real handshake, masked client -> server transfer, and unmasked server -> client echo."

	| doneSem receivedText receivedBinary |

	doneSem := Semaphore new.

	server addService: '/echo' action: [ :req |
		serverWs := req asWebSocket.
		serverWs onMessage: [ :data :type :ws |
			ws send: data
		].
		serverWs run
	].

	clientWs := WebClient webSocketTo: 'ws://127.0.0.1:' , port asString , '/echo'.
	self assert: (clientWs isKindOf: WebSocket13).
	self assert: clientWs masking.

	clientWs onMessage: [ :data :type :ws |
		type = 1 ifTrue: [ receivedText := data ].
		type = 2 ifTrue: [
			receivedBinary := data.
			doneSem signal
		]
	].
	clientWs fork.

	"1. send UTF-8 text  (inclusive Umlaute & Emoji)"
	clientWs send: 'Hallo Cuis Smalltalk – äöü 🚀'.
	"2. send binary-data (16-Bit Extended Payload > 125 Bytes)"
	clientWs send: (ByteArray new: 512 withAll: 16rAB).

	self assert: (doneSem waitTimeoutMSecs: 2000) not description: 'Timeout wait for Echo'.
	self assert: receivedText equals: 'Hallo Cuis Smalltalk – äöü 🚀'.
	self assert: receivedBinary size equals: 512.
	self assert: (receivedBinary allSatisfy: [ :b | b = 16rAB ])
! !

!WebSocket13IntegrationTest methodsFor: 'tests - end to end' stamp: 'schorsch 11/Dec/2026, 12:35:30 pm (UTC)'!
testGracefulCloseHandshakeOverLocalhost
	"Verifies the two-way closing handshake over TCP"

	| serverClosedSem clientClosedSem |

	serverClosedSem := Semaphore new.
	clientClosedSem := Semaphore new.

	server addService: '/close' action: [ :req |
		serverWs := req asWebSocket.
		serverWs onClose: [ :ws | serverClosedSem signal ].
		serverWs run
	].

	clientWs := WebClient webSocketTo: 'ws://127.0.0.1:' , port asString , '/close'.
	clientWs onClose: [ :ws | clientClosedSem signal ].
	clientWs fork.

	clientWs close.

	self assert: (serverClosedSem waitTimeoutMSecs: 2000) not description: 'Server did not complete the close operation'.
	self assert: (clientClosedSem waitTimeoutMSecs: 2000) not description: 'Client did not complete the close operation'
	! !

!WebSocket13IntegrationTest methodsFor: 'tests - end to end' stamp: 'schorsch 11/Dec/2026, 12:36:13 pm (UTC)'!
testPingPongOverLocalhost
	"Checks whether the server automatically responds to a client ping with a pong."

	| pongSem pongPayload |

	pongSem := Semaphore new.

	server addService: '/ping' action: [ :req |
		serverWs := req asWebSocket.
		serverWs run
	].

	clientWs := WebClient webSocketTo: 'ws://127.0.0.1:' , port asString , '/ping'.
	clientWs onPong: [ :payload :ws |
		pongPayload := payload.
		pongSem signal
	].
	clientWs fork.

	clientWs ping: 'heartbeat-42' asUtf8Bytes.

	self assert: (pongSem waitTimeoutMSecs: 2000) not description: 'Timeout while waiting for pong'.
	self assert: (UnicodeString fromUtf8Bytes: pongPayload) equals: 'heartbeat-42'
! !

!WebSocket13Test methodsFor: 'tests - protocol errors' stamp: 'schorsch 9/Dec/2026, 3:58:38 pm (UTC)'!
testRejectFragmentedControlFrame
    | rawBytes |

    ws masking: true.
    rawBytes := #[16r09 16r02 16r48 16r69]. "FIN=0 bei Ping (Opcode 9)"
    
    self should: [ ws readFrameFrom: rawBytes readStream ] raise: Error
! !

!WebSocket13Test methodsFor: 'tests - protocol errors' stamp: 'schorsch 9/Dec/2026, 3:59:30 pm (UTC)'!
testRejectInvalidUtf8
    | rawBytes |

    ws masking: true.
    rawBytes := #[16r81 16r02 16rFF 16rFE].
    
    self should: [ ws readFrameFrom: rawBytes readStream ] raise: Error
! !

!WebSocket13Test methodsFor: 'tests - protocol errors' stamp: 'schorsch 9/Dec/2026, 3:59:16 pm (UTC)'!
testRejectNonMinimal16BitLength
    | rawBytes |

    ws masking: true.
    rawBytes := #[16r82 16r7E 16r00 16r7D] , (ByteArray new: 125 withAll: 0).
    
    self should: [ ws readFrameFrom: rawBytes readStream ] raise: Error
! !

!WebSocket13Test methodsFor: 'tests - protocol errors' stamp: 'schorsch 9/Dec/2026, 3:58:57 pm (UTC)'!
testRejectOversizedControlFrame
    | rawBytes |

    ws masking: true.
    rawBytes := #[16r89 16r7E 16r00 16r7E] , (ByteArray new: 126 withAll: 0).
    
    self should: [ ws readFrameFrom: rawBytes readStream ] raise: Error
! !

!WebSocket13Test methodsFor: 'tests - protocol errors' stamp: 'schorsch 9/Dec/2026, 3:58:22 pm (UTC)'!
testRejectReservedBits
    | rawBytes |

    ws masking: true.
    rawBytes := #[16r91 16r00]. "RSV1 gesetzt (0x10)"
    
    self should: [ ws readFrameFrom: rawBytes readStream ] raise: Error
! !

!WebSocket13Test methodsFor: 'tests - protocol errors' stamp: 'schorsch 9/Dec/2026, 3:59:38 pm (UTC)'!
testRejectReservedCloseCode
    | rawBytes |

    ws masking: true.
    "Close (0x88), Len 2, Code 1005 (0x03ED)"
    rawBytes := #[16r88 16r02 16r03 16rED].
    
    self should: [ ws readFrameFrom: rawBytes readStream ] raise: Error! !

!WebSocket13Test methodsFor: 'tests - protocol errors' stamp: 'schorsch 11/Dec/2026, 12:39:27 pm (UTC)'!
testRejectUnmaskedClientFrameOnServer

    | rawBytes |

    ws masking: false. "server expects mask=1"
    rawBytes := #[16r81 16r05 16r48 16r65 16r6C 16r6C 16r6F].
    
    self should: [ ws readFrameFrom: rawBytes readStream ] raise: Error
! !

!WebSocket13Test methodsFor: 'tests - fragmentation' stamp: 'schorsch 11/Dec/2026, 12:39:01 pm (UTC)'!
testFragmentedTextWithInterleavedPing
    "Fragment 1 ('Hel') -> Ping ('ping') -> Fragment 2 ('lo')"

    | frag1 pingFrame frag2 inStream pongBytes |

    ws masking: true. "Unmasked frames for a compact test vector"
    frag1 := #[16r01 16r03 16r48 16r65 16r6C].
    pingFrame := #[16r89 16r04 16r70 16r69 16r6E 16r67].
    frag2 := #[16r80 16r02 16r6C 16r6F].
    
    inStream := (frag1 , pingFrame , frag2) readStream.
    [ inStream atEnd ] whileFalse: [ ws readFrameFrom: inStream ].
    
    "1. Ping was received and automatically answered with Pong"
    self assert: receivedPings size equals: 1.
    self assert: receivedPings first equals: 'ping' asUtf8Bytes.
    pongBytes := outStream contents.
    self assert: (pongBytes first bitAnd: 16r0F) equals: 10. "Opcode 10 = Pong"
    
    "2.Fragmented message was correctly reassembled into 'Hello'"
    self assert: receivedMessages size equals: 1.
    self assert: receivedMessages first first equals: 'Hello'
! !

!WebSocket13Test methodsFor: 'tests - framing' stamp: 'schorsch 9/Dec/2026, 3:55:21 pm (UTC)'!
testExtendedPayload16BitBinary
    "256 Bytes unmaskiert (Client-Modus), Opcode=2"

    | header payload rawBytes |

    ws masking: true.
    header := #[16r82 16r7E 16r01 16r00].
    payload := ByteArray new: 256 withAll: 16rAA.
    rawBytes := header , payload.
    
    ws readFrameFrom: rawBytes readStream.
    
    self assert: receivedMessages size equals: 1.
    self assert: receivedMessages first first equals: payload.
    self assert: receivedMessages first second equals: 2
! !

!WebSocket13Test methodsFor: 'tests - framing' stamp: 'schorsch 11/Dec/2026, 12:29:37 pm (UTC)'!
testSendUnmaskedAndMaskedRoundtrip
    "Sends a masked frame and reads it back in server mode"

    | sentBytes |

    ws masking: true.
    ws send: 'Cuis Smalltalk'.
    sentBytes := outStream contents.
    
    "Now read as server"
    ws masking: false.
    ws readFrameFrom: sentBytes readStream.
    
    self assert: receivedMessages size equals: 1.
    self assert: receivedMessages first first equals: 'Cuis Smalltalk'

! !

!WebSocket13Test methodsFor: 'tests - framing' stamp: 'schorsch 9/Dec/2026, 3:54:00 pm (UTC)'!
testSingleFrameMaskedText
    "RFC 6455 5.7: FIN=1, Opcode=1, Mask=1, Key=37 FA 21 3D, Payload='Hello'"

    | rawBytes |

    rawBytes := #[16r81 16r85 16r37 16rFA 16r21 16r3D 16r7F 16r9F 16r4D 16r51 16r58].
    
    ws readFrameFrom: rawBytes readStream.
    
    self assert: receivedMessages size equals: 1.
    self assert: receivedMessages first first equals: 'Hello'.
    self assert: receivedMessages first second equals: 1

! !

!WebSocket13Test methodsFor: 'tests - framing' stamp: 'schorsch 11/Dec/2026, 12:30:26 pm (UTC)'!
testSingleFrameUnmaskedTextAsClient
    "client-mode (masking = true): accepts unmasked server-frames"

    | rawBytes |

    ws masking: true.
    rawBytes := #[16r81 16r05 16r48 16r65 16r6C 16r6C 16r6F].
    
    ws readFrameFrom: rawBytes readStream.
    
    self assert: receivedMessages size equals: 1.
    self assert: receivedMessages first first equals: 'Hello'
! !

!WebSocket13Test methodsFor: 'tests - framing' stamp: 'schorsch 11/Dec/2026, 12:31:11 pm (UTC)'!
testXorMaskingAllRemainders
	"checks 4x-Unrolling for lengths 0, 1, 2, 3, 4, 5, 7, 1023 Bytes"

	| mask |

	mask := #[16r37 16rFA 16r21 16r3D].
	#(0 1 2 3 4 5 7 1023) do: [ :len |
		| original working |
		original := ByteArray new: len.
		1 to: len do: [ :idx | original at: idx put: (idx bitAnd: 16rFF) ].
		working := original copy.
		
		"Applying XOR twice must exactly restore the original."
		ws xor: working with: mask.
		len > 0 ifTrue: [ self deny: working = original ].
		ws xor: working with: mask.
		self assert: working equals: original
	]! !

!WebSocket13Test methodsFor: 'setUp/tearDown' stamp: 'schorsch 11/Dec/2026, 12:28:49 pm (UTC)'!
setUp

	super setUp.

	ws := WebSocket13 new.
	"outStream := WriteStream on: (ByteArray new: 256)."
	outStream := MockSocketStream new.
	
	"Set the internal stream to our WriteStream so that send/pong/close do not encounter a nil value."
	ws instVarNamed: 'stream' put: outStream.

	"Server-Mode: expects masked frames from client, send unmasked frames"
	ws masking: false.
    
	receivedMessages := OrderedCollection new.
	receivedPings := OrderedCollection new.
	receivedPongs := OrderedCollection new.
    
	ws onMessage: [ :data :type :socket | receivedMessages add: (Array with: data with: type) ].
	ws onPing: [ :payload :socket | receivedPings add: payload ].
	ws onPong: [ :payload :socket | receivedPongs add: payload ]
! !

!WebSocket13Test methodsFor: 'tests - close handling' stamp: 'schorsch 11/Dec/2026, 12:26:26 pm (UTC)'!
testInvalidUtf8Sends1007CloseFrameBeforeError
    "Invalid UTF-8 triggers a Close 1007 (0x03EF) before the exception is thrown."

    | invalidUtf8 sentBytes reason |

    ws masking: false.
    invalidUtf8 := #[16r81 16r82 16r00 16r00 16r00 16r00 16rFF 16rFE].
    
    self should: [ ws readFrameFrom: invalidUtf8 readStream ] raise: Error.
    
    sentBytes := outStream contents.
    self assert: (sentBytes at: 1) equals: 16r88.
    self assert: (sentBytes at: 2) >= 2. "At least 2 bytes statuscode (here 37 incl. reason)"
    self assert: (sentBytes at: 3) equals: 16r03.
    self assert: (sentBytes at: 4) equals: 16rEF. "1007 = 0x03EF"

    reason := UnicodeString fromUtf8Bytes: (sentBytes copyFrom: 5 to: sentBytes size).
    self assert: reason equals: 'Protocol error: invalid UTF-8 in text message'
! !

!WebSocket13Test methodsFor: 'tests - close handling' stamp: 'schorsch 11/Dec/2026, 12:27:10 pm (UTC)'!
testProtocolErrorSends1002CloseFrameBeforeError
    "Fragmented control frame sends Close 1002 (0x03EA) plus reason"

    | badControl sentBytes reason |

    ws masking: false.
    badControl := #[16r09 16r80 16r00 16r00 16r00 16r00].
    
    self should: [ ws readFrameFrom: badControl readStream ] raise: Error.
    
    sentBytes := outStream contents.
    self assert: (sentBytes at: 1) equals: 16r88.
    self assert: (sentBytes at: 2) >= 2. "At least 2 bytes statuscode (hier 37 incl. reason)"
    self assert: (sentBytes at: 3) equals: 16r03.
    self assert: (sentBytes at: 4) equals: 16rEA. "1002 = 0x03EA"
    
    reason := UnicodeString fromUtf8Bytes: (sentBytes copyFrom: 5 to: sentBytes size).
    self assert: reason equals: 'Protocol error: invalid control frame'
! !

!WebSocket13Test methodsFor: 'tests - close handling' stamp: 'schorsch 11/Dec/2026, 12:27:39 pm (UTC)'!
testRemoteInitiatedCloseEchoesStatusCode
    "Remote sends Close 1001 (Going Away) -> we respond with Close 1001"

    | remoteClose sentBytes |

    ws masking: false.
    "Masked Close Frame mit Code 1001 (0x03E9), Key 00 00 00 00"
    remoteClose := #[16r88 16r82 16r00 16r00 16r00 16r00 16r03 16rE9].
    
    ws readFrameFrom: remoteClose readStream.
    
    sentBytes := outStream contents.
    self assert: sentBytes size equals: 4.
    self assert: (sentBytes at: 1) equals: 16r88. "FIN=1, Opcode=8"
    self assert: (sentBytes at: 2) equals: 16r02. "Unmasked, Len=2"
    self assert: (sentBytes at: 3) equals: 16r03. "Code High Byte"
    self assert: (sentBytes at: 4) equals: 16rE9. "Code Low Byte (1001)"
! !

!WebSocket13Test methodsFor: 'tests - message size limit' stamp: 'schorsch 10/Dec/2026, 8:32:50 am (UTC)'!
testRejectFragmentedMessageExceedingMaxMessageSizeWith1009
	| frag1 frag2 sentBytes |

	ws masking: false.
	ws maxMessageSize: 4.
	"Fragment 1: 'Hel' (3 Bytes, masked)"
	frag1 := #[16r01 16r83 16r00 16r00 16r00 16r00 16r48 16r65 16r6C].
	"Fragment 2: 'lo' (2 Bytes, masked) -> Summe 5 Bytes > 4"
	frag2 := #[16r80 16r82 16r00 16r00 16r00 16r00 16r6C 16r6F].
	
	ws readFrameFrom: frag1 readStream.
	self should: [ ws readFrameFrom: frag2 readStream ] raise: Error.
	
	sentBytes := outStream contents.
	self assert: (sentBytes at: 1) equals: 16r88.
	self assert: (sentBytes at: 3) equals: 16r03.
	self assert: (sentBytes at: 4) equals: 16rF1 "1009 = 0x03F1"! !

!WebSocket13Test methodsFor: 'tests - message size limit' stamp: 'schorsch 11/Dec/2026, 12:25:26 pm (UTC)'!
testRejectSingleFrameExceedingMaxMessageSizeWith1009
	| frame sentBytes |

	ws masking: false.
	ws maxMessageSize: 4.
	"Masked text-frame with 5 bytes ('Hello'), Key 00 00 00 00"
	frame := #[16r81 16r85 16r00 16r00 16r00 16r00 16r48 16r65 16r6C 16r6C 16r6F].
	
	self should: [ ws readFrameFrom: frame readStream ] raise: Error.
	
	sentBytes := outStream contents.
	self assert: (sentBytes at: 1) equals: 16r88.
	self assert: (sentBytes at: 3) equals: 16r03.
	self assert: (sentBytes at: 4) equals: 16rF1 "1009 = 0x03F1"
! !

!WebSocket13Test methodsFor: 'test - concurrency' stamp: 'schorsch 11/Dec/2026, 12:24:47 pm (UTC)'!
testConcurrentSendsDoNotInterleaveFrames

	| p1 p2 done1 done2 resultStream frames |

	ws masking: false.
	done1 := Semaphore new.
	done2 := Semaphore new.

	p1 := [
		50 timesRepeat: [ ws send: 'AAAA-1111' ].
		done1 signal
	] fork.

	p2 := [
		50 timesRepeat: [ ws send: 'BBBB-2222' ].
		done2 signal
	] fork.

	self assert: (done1 waitTimeoutMSecs: 2000) not.
	self assert: (done2 waitTimeoutMSecs: 2000) not.

	"Re-read every 100 frames: in the event of frame intermixing, `readFrameFrom:` would fail immediately."
	resultStream := outStream contents readStream.
	frames := OrderedCollection new.
	ws masking: true. "read unmasked frames"
	ws onMessage: [ :data :type :socket | frames add: data ].

	[ resultStream atEnd ] whileFalse: [
		ws readFrameFrom: resultStream
	].

	self assert: frames size equals: 100.
	self assert: (frames count: [ :m | m = 'AAAA-1111' ]) equals: 50.
	self assert: (frames count: [ :m | m = 'BBBB-2222' ]) equals: 50
	! !

!WebSocket13Test methodsFor: 'tests - eof' stamp: 'schorsch 10/Dec/2026, 8:21:25 am (UTC)'!
testCleanEofBetweenFramesReturnsNil

	ws masking: true.
	self assert: (ws readFrameFrom: #[] readStream) isNil
! !

!WebSocket13Test methodsFor: 'tests - eof' stamp: 'schorsch 11/Dec/2026, 12:22:39 pm (UTC)'!
testTruncatedExtendedLengthRaisesError
	"Len=126 expected 2 length-bytes, but only 1 byte available"

	ws masking: true.
	self should: [ ws readFrameFrom: #[16r82 16r7E 16r01] readStream ] raise: Error
! !

!WebSocket13Test methodsFor: 'tests - eof' stamp: 'schorsch 11/Dec/2026, 12:23:22 pm (UTC)'!
testTruncatedHeaderRaisesError
	"Only byte 1 available, byte 2 missing"

	ws masking: true.
	self should: [ ws readFrameFrom: #[16r81] readStream ] raise: Error
! !

!WebSocket13Test methodsFor: 'tests - eof' stamp: 'schorsch 11/Dec/2026, 12:23:45 pm (UTC)'!
testTruncatedPayloadRaisesError
	"Declares a 5-byte payload ('Hello'), but provides only 3 bytes ('Hel')"

	ws masking: true.
	self should: [ ws readFrameFrom: #[16r81 16r05 16r48 16r65 16r6C] readStream ] raise: Error! !

!WebSocket13Test methodsFor: 'tests - handshake' stamp: 'schorsch 9/Dec/2026, 6:00:35 pm (UTC)'!
testHandshakeRejectsMissingConnectionUpgrade
	| reqStream req mockStream |

	reqStream := (
		'GET /chat HTTP/1.1' , String crlfString ,
		'Host: server.example.com' , String crlfString ,
		'Upgrade: websocket' , String crlfString ,
		'Sec-WebSocket-Key: dGhlIHNhbXBsZSBub25jZQ==' , String crlfString ,
		'Sec-WebSocket-Version: 13' , String crlfString ,
		String crlfString
	) readStream.
    
	mockStream := MockSocketStream new.
	req := WebRequest readFrom: reqStream.
	req instVarNamed: 'stream' put: mockStream.
    
	ws := req asWebSocket.
	self assert: ws isNil.
	self assert: (mockStream contents asString includesSubString: '400')
! !

!WebSocket13Test methodsFor: 'tests - handshake' stamp: 'schorsch 9/Dec/2026, 9:19:10 pm (UTC)'!
testInitializeFromWsAndWssUrls
	| client |

	client := WebClient new.
	client initializeFromUrl: 'ws://example.com:8080/chat'.
	self assert: (client instVarNamed: 'scheme') equals: 'http'.
	self assert: client server equals: 'example.com:8080'.
	
	client := WebClient new.
	client initializeFromUrl: 'wss://secure.example.com/ws'.
	self assert: (client instVarNamed: 'scheme') equals: 'https'.
	self assert: client server equals: 'secure.example.com'! !

!WebSocket13Test methodsFor: 'tests - handshake' stamp: 'schorsch 9/Dec/2026, 5:58:23 pm (UTC)'!
testValidHandshakeUpgrade
	| reqStream req mockStream |

	reqStream := (
		'GET /chat HTTP/1.1' , String crlfString ,
		'Host: server.example.com' , String crlfString ,
		'Upgrade: websocket' , String crlfString ,
		'Connection: keep-alive, Upgrade' , String crlfString ,
		'Sec-WebSocket-Key: dGhlIHNhbXBsZSBub25jZQ==' , String crlfString ,
		'Sec-WebSocket-Version: 13' , String crlfString ,
		String crlfString
	) readStream.
	
	mockStream := MockSocketStream new.
	req := WebRequest readFrom: reqStream.
	req instVarNamed: 'stream' put: mockStream.
	
	ws := req asWebSocket.
	self assert: (ws isKindOf: WebSocket13).
	self deny: ws masking.
	self assert: (mockStream contentsAsString includesSubString: '101 Switching Protocols').
	self assert: (mockStream contentsAsString includesSubString: 's3pPLMBiTxaQ9kYGzzhZRbK+xOo=')
	! !

!WebSocket13Test methodsFor: 'tests - handshake' stamp: 'schorsch 11/Dec/2026, 12:21:37 pm (UTC)'!
testWebUtilsHash13ArbitraryKey
	"Well-known test vector for checking endianness"

	self
		assert: (WebUtils webSocketHash13: 'x3JJHMbDL1EzLkh9GBhXDw==')
		equals: 'HSmrc0sMlYUkAGmm5OPpG2HaGWk='! !

!WebSocket13Test methodsFor: 'tests - handshake' stamp: 'schorsch 9/Dec/2026, 9:16:07 pm (UTC)'!
testWebUtilsHash13RFCVector

	self
		assert: (WebUtils webSocketHash13: 'dGhlIHNhbXBsZSBub25jZQ==')
		equals: 's3pPLMBiTxaQ9kYGzzhZRbK+xOo='
! !

!WebSocket13Test methodsFor: 'tests - utilities' stamp: 'schorsch 11/Dec/2026, 12:20:55 pm (UTC)'!
testRandomBytes
	| b0 b4 b16 b64 b16Second |

	"1. Borderline case: count = 0"
	b0 := WebUtils randomBytes: 0.
	self assert: (b0 isKindOf: ByteArray).
	self assert: b0 size equals: 0.

	"2. Typical key lengths: (4-Byte Masking-Key, 16-Byte Nonce, >32-Byte Multi-Block)"
	b4 := WebUtils randomBytes: 4.
	self assert: (b4 isKindOf: ByteArray).
	self assert: b4 size equals: 4.

	b16 := WebUtils randomBytes: 16.
	self assert: (b16 isKindOf: ByteArray).
	self assert: b16 size equals: 16.

	b64 := WebUtils randomBytes: 64.
	self assert: (b64 isKindOf: ByteArray).
	self assert: b64 size equals: 64.

	"3. Inequality & Non-Zero Check"
	b16Second := WebUtils randomBytes: 16.
	self deny: (b16 = b16Second).
	self deny: (b16 allSatisfy: [ :byte | byte = 0 ])
	! !

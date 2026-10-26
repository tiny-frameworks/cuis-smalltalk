'From Cuis7.9 [latest update: #8266] on 26 October 2026 at 9:49:10 am'!
'Description '!
!provides: 'NexLoggerTests' 1 4!
!requires: 'NexLogger' 1 5 nil!
SystemOrganization addCategory: #'NexLoggerTests-Core'!
SystemOrganization addCategory: #'NexLoggerTests-Appender'!
SystemOrganization addCategory: #'NexLoggerTests-Helper'!


!classDefinition: #NexMockAppender category: #'NexLoggerTests-Helper'!
Object subclass: #NexMockAppender
	instanceVariableNames: 'lastFormattedMessage formatter'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLoggerTests-Helper'!
!classDefinition: 'NexMockAppender class' category: #'NexLoggerTests-Helper'!
NexMockAppender class
	instanceVariableNames: ''!

!classDefinition: #NexAsyncAppenderTest category: #'NexLoggerTests-Appender'!
TestCase subclass: #NexAsyncAppenderTest
	instanceVariableNames: 'asyncAppender memoryAppender'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLoggerTests-Appender'!
!classDefinition: 'NexAsyncAppenderTest class' category: #'NexLoggerTests-Appender'!
NexAsyncAppenderTest class
	instanceVariableNames: ''!

!classDefinition: #NexLoggerPayloadTest category: #'NexLoggerTests-Core'!
TestCase subclass: #NexLoggerPayloadTest
	instanceVariableNames: 'logger mockAppender'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLoggerTests-Core'!
!classDefinition: 'NexLoggerPayloadTest class' category: #'NexLoggerTests-Core'!
NexLoggerPayloadTest class
	instanceVariableNames: ''!

!classDefinition: #NexLoggerTest category: #'NexLoggerTests-Core'!
TestCase subclass: #NexLoggerTest
	instanceVariableNames: 'logger memoryAppender'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLoggerTests-Core'!
!classDefinition: 'NexLoggerTest class' category: #'NexLoggerTests-Core'!
NexLoggerTest class
	instanceVariableNames: ''!


!NexMockAppender commentStamp: '<historical>' prior: 0!
I am a Mock Appender for Tests only!

!NexMockAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 5:51:48 pm (UTC)'!
formatter

	^ formatter ifNil: [ formatter := NexDefaultLogFormatter new ]! !

!NexMockAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 5:52:27 pm (UTC)'!
formatter: aFormatter
	"Set the value of formatter"

	formatter := aFormatter! !

!NexMockAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 5:51:22 pm (UTC)'!
lastFormattedMessage
	"Answer the value of lastFormattedMessage"

	^ lastFormattedMessage! !

!NexMockAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 5:51:22 pm (UTC)'!
lastFormattedMessage: anObject
	"Set the value of lastFormattedMessage"

	lastFormattedMessage := anObject! !

!NexMockAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 5:52:55 pm (UTC)'!
name

	^ #mock! !

!NexMockAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 5:53:34 pm (UTC)'!
recordTag: tagString message: msg payload: aPayload

	lastFormattedMessage := self formatter 
		formatMessage: msg 
		tag: tagString 
		payload: aPayload.
		! !

!NexAsyncAppenderTest methodsFor: 'tests' stamp: 'schorsch 26/Oct/2026, 8:48:50 am (UTC)'!
testAsyncLogging
	
	"1. Send message"
	asyncAppender recordTag: 'ASYNC' message: 'Schnell'.
	
	"2. Check immediately – the queue has likely not been processed yet."
	"This check is theoretically flaky, but the test is usually faster than the worker."
	self assert: memoryAppender logs isEmpty. 
	
	"3. Invoke FLUSH – wait until everything has gone through"
	asyncAppender flush.
	
	"4. It MUST be there now"
	self assert: memoryAppender logs size equals: 1.
	self assert: (memoryAppender logs first includesSubString: 'Schnell').
! !

!NexAsyncAppenderTest methodsFor: 'setUp/tearDown' stamp: 'schorsch 24/Oct/2026, 1:36:41 pm (UTC)'!
setUp
	super setUp.

	memoryAppender := NexMemoryAppender new.
	asyncAppender := NexAsyncAppender decorate: memoryAppender.
	! !

!NexAsyncAppenderTest methodsFor: 'setUp/tearDown' stamp: 'schorsch 24/Oct/2026, 1:37:03 pm (UTC)'!
tearDown

	asyncAppender stopWorker.
	
	super tearDown.
	
! !

!NexLoggerPayloadTest methodsFor: 'setUp/tearDown' stamp: 'schorsch 23/Oct/2026, 5:54:58 pm (UTC)'!
setUp

	super setUp.

	mockAppender := NexMockAppender new.
	logger := NexLogger new
		clearAppenders;
		addAppender: mockAppender;
		yourself.
		
! !

!NexLoggerPayloadTest methodsFor: 'tests' stamp: 'schorsch 23/Oct/2026, 5:56:09 pm (UTC)'!
testDefaultFormatterWithAssociationArrayPayload

	logger 
		info: 'Peer connected' 
		payload: { #peerId -> 'node-42' . #ip -> '192.168.1.10' }.
	
	self assert: mockAppender lastFormattedMessage equals: '[INFO] Peer connected (peerId=''node-42'' ip=''192.168.1.10'')'! !

!NexLoggerPayloadTest methodsFor: 'tests' stamp: 'schorsch 23/Oct/2026, 5:56:32 pm (UTC)'!
testDefaultFormatterWithDictionaryPayload
	| payloadDict |
	
	payloadDict := Dictionary new.
	payloadDict at: #code put: 200.
	
	logger info: 'Response OK' payload: payloadDict.
	
	self assert: mockAppender lastFormattedMessage equals: '[INFO] Response OK (code=200)'! !

!NexLoggerPayloadTest methodsFor: 'tests' stamp: 'schorsch 26/Oct/2026, 8:44:28 am (UTC)'!
testDefaultFormatterWithoutPayload

	logger info: 'System started'.
	self assert: mockAppender lastFormattedMessage equals: '[INFO] System started'! !

!NexLoggerPayloadTest methodsFor: 'tests' stamp: 'schorsch 26/Oct/2026, 8:44:10 am (UTC)'!
testJsonFormatterWithPayload
	| jsonDict |
	
	mockAppender formatter: NexJsonLogFormatter new.
	
	logger 
		info: 'RPC Call' 
		payload: { #method -> 'ping' . #id -> 1 }.
	
	"Parse JSON back into a dictionary to allow for testing that is independent of key order"
	jsonDict := Json readFrom: (mockAppender lastFormattedMessage) readStream.

	self assert: (jsonDict at: 'level') equals: 'INFO'.
	self assert: (jsonDict at: 'message') equals: 'RPC Call'.
	self assert: ((jsonDict at: 'payload') at: 'method') equals: 'ping'.
	self assert: ((jsonDict at: 'payload') at: 'id') equals: 1.
	self assert: (jsonDict includesKey: 'unixTS')
! !

!NexLoggerTest methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 4:32:19 pm (UTC)'!
logger
	"Answer the value of logger"

	^ logger! !

!NexLoggerTest methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 4:32:19 pm (UTC)'!
logger: anObject
	"Set the value of logger"

	logger := anObject! !

!NexLoggerTest methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 4:32:19 pm (UTC)'!
memoryAppender
	"Answer the value of memoryAppender"

	^ memoryAppender! !

!NexLoggerTest methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 4:32:19 pm (UTC)'!
memoryAppender: anObject
	"Set the value of memoryAppender"

	memoryAppender := anObject! !

!NexLoggerTest methodsFor: 'tests' stamp: 'schorsch 23/Oct/2026, 4:33:25 pm (UTC)'!
testAppenderManagement

	self assert: logger appenders size equals: 1.
	logger removeAppender: memoryAppender.
	self assert: logger appenders isEmpty.
! !

!NexLoggerTest methodsFor: 'tests' stamp: 'schorsch 26/Oct/2026, 8:45:42 am (UTC)'!
testBlockEvaluationPerformance
	"Check whether blocks are executed ONLY if the level is appropriate"

	| wasEvaluated |
	
	wasEvaluated := false.
	
	logger level: #ERROR.
	
	"Info is below Error; the block must NOT be executed."
	logger info: [ (wasEvaluated := true) asString. ].
	self deny: wasEvaluated description: 'Block wurde ausgeführt, obwohl Level zu niedrig war!!!!'.

	"Now we will test the positive case"
	logger error: [ (wasEvaluated := true) asString. ].
	self assert: wasEvaluated description: 'Block wurde nicht ausgeführt, obwohl Level passte.'.
	
! !

!NexLoggerTest methodsFor: 'tests' stamp: 'schorsch 26/Oct/2026, 8:46:19 am (UTC)'!
testLogLevelFiltering
	"Check whether levels are being maintained"
	
	logger level: #INFO.
	
	logger info: 'Info Message'.
	logger debug: 'Debug Message'. "Should be ignored"
	logger error: 'Error Message'.
	
	self assert: memoryAppender logs size equals: 2.
	self assert: (memoryAppender logs first includesSubString: 'Info Message').
	self assert: (memoryAppender logs last includesSubString: 'Error Message').
! !

!NexLoggerTest methodsFor: 'setUp/tearDown' stamp: 'schorsch 26/Oct/2026, 8:46:42 am (UTC)'!
setUp
	super setUp.

	memoryAppender := NexMemoryAppender new.
	logger := NexLogger new.
	logger clearAppenders. "Delete Standard Transcript"
	logger addAppender: memoryAppender.! !

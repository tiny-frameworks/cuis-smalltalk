'From Cuis7.9 [latest update: #8266] on 24 October 2026 at 6:42:12 pm'!
'Description '!
!provides: 'NexLoggingTests' 1 10!
!requires: 'NexLogging' 1 7 nil!
SystemOrganization addCategory: #'NexLoggingTests-Core'!
SystemOrganization addCategory: #'NexLoggingTests-Appenders'!
SystemOrganization addCategory: #'NexLoggingTests-Helpers'!


!classDefinition: #NexMockAppender category: #'NexLoggingTests-Helpers'!
Object subclass: #NexMockAppender
	instanceVariableNames: 'lastFormattedMessage formatter'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLoggingTests-Helpers'!
!classDefinition: 'NexMockAppender class' category: #'NexLoggingTests-Helpers'!
NexMockAppender class
	instanceVariableNames: ''!

!classDefinition: #NexAsyncAppenderTest category: #'NexLoggingTests-Appenders'!
TestCase subclass: #NexAsyncAppenderTest
	instanceVariableNames: 'asyncAppender memoryAppender'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLoggingTests-Appenders'!
!classDefinition: 'NexAsyncAppenderTest class' category: #'NexLoggingTests-Appenders'!
NexAsyncAppenderTest class
	instanceVariableNames: ''!

!classDefinition: #NexFileAppenderTest category: #'NexLoggingTests-Appenders'!
TestCase subclass: #NexFileAppenderTest
	instanceVariableNames: 'testFile appender'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLoggingTests-Appenders'!
!classDefinition: 'NexFileAppenderTest class' category: #'NexLoggingTests-Appenders'!
NexFileAppenderTest class
	instanceVariableNames: ''!

!classDefinition: #NexLoggerPayloadTest category: #'NexLoggingTests-Core'!
TestCase subclass: #NexLoggerPayloadTest
	instanceVariableNames: 'logger mockAppender'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLoggingTests-Core'!
!classDefinition: 'NexLoggerPayloadTest class' category: #'NexLoggingTests-Core'!
NexLoggerPayloadTest class
	instanceVariableNames: ''!

!classDefinition: #NexLoggerTest category: #'NexLoggingTests-Core'!
TestCase subclass: #NexLoggerTest
	instanceVariableNames: 'logger memoryAppender'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLoggingTests-Core'!
!classDefinition: 'NexLoggerTest class' category: #'NexLoggingTests-Core'!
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

!NexAsyncAppenderTest methodsFor: 'tests' stamp: 'schorsch 24/Oct/2026, 1:37:27 pm (UTC)'!
testAsyncLogging
	
	"1. Nachricht schicken"
	asyncAppender recordTag: 'ASYNC' message: 'Schnell'.
	
	"2. Sofort prüfen - Queue ist wahrscheinlich noch nicht abgearbeitet"
	"Dieser Check ist theoretisch flaky, aber meistens ist der Test schneller als der Worker"
	self assert: memoryAppender logs isEmpty. 
	
	"3. FLUSH aufrufen - Warten bis alles durch ist"
	asyncAppender flush.
	
	"4. Jetzt MUSS es da sein"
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

!NexFileAppenderTest methodsFor: 'setUp/tearDown' stamp: 'schorsch 24/Oct/2026, 3:27:28 pm (UTC)'!
setUp

	super setUp.
	

	testFile := DirectoryEntry workingDirectory // ('nexlogger-test-' , 999999 atRandom printString , '.log').
	appender := NexFileAppender newOn: testFile.
! !

!NexFileAppenderTest methodsFor: 'setUp/tearDown' stamp: 'schorsch 24/Oct/2026, 7:36:40 am (UTC)'!
tearDown

	appender lockFile releaseLock.
	testFile exists ifTrue: [
		testFile delete.
	].
	
	super tearDown.
	! !

!NexFileAppenderTest methodsFor: 'tests' stamp: 'schorsch 24/Oct/2026, 4:08:36 pm (UTC)'!
testAppenderWritesWithLocking

	appender useLocking: true.
	appender recordTag: 'INFO' message: 'Locked Test' payload: nil.
	
	self assert: testFile exists.
	self assert: (testFile fileContents includesSubString: 'Locked Test').
	self deny: appender lockFile isLocked "Lock muss nach dem Schreiben gelöscht sein"
	
! !

!NexFileAppenderTest methodsFor: 'tests' stamp: 'schorsch 24/Oct/2026, 3:41:31 pm (UTC)'!
testFileCreationAndWriting

	self deny: testFile exists.

	"Wir simulieren den Aufruf vom Logger (RecordTag -> Record)"
	appender recordTag: 'TEST' message: 'Hallo Datei'.
	
	self assert: testFile exists.
	self assert: (testFile fileContents includesSubString: 'Hallo Datei').
	self assert: (testFile fileContents includesSubString: '[TEST]').
! !

!NexFileAppenderTest methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:25:43 am (UTC)'!
appender
	"Answer the value of appender"

	^ appender! !

!NexFileAppenderTest methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:25:43 am (UTC)'!
appender: anObject
	"Set the value of appender"

	appender := anObject! !

!NexFileAppenderTest methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:25:43 am (UTC)'!
testFile
	"Answer the value of testFile"

	^ testFile! !

!NexFileAppenderTest methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:25:43 am (UTC)'!
testFile: anObject
	"Set the value of testFile"

	testFile := anObject! !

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

!NexLoggerPayloadTest methodsFor: 'tests' stamp: 'schorsch 23/Oct/2026, 5:56:51 pm (UTC)'!
testDefaultFormatterWithoutPayload

	logger info: 'System gestartet'.
	self assert: mockAppender lastFormattedMessage equals: '[INFO] System gestartet'! !

!NexLoggerPayloadTest methodsFor: 'tests' stamp: 'schorsch 23/Oct/2026, 8:29:01 pm (UTC)'!
testJsonFormatterWithPayload
	| jsonDict |
	
	mockAppender formatter: NexJsonLogFormatter new.
	
	logger 
		info: 'RPC Call' 
		payload: { #method -> 'ping' . #id -> 1 }.
	
	"JSON zurück in Dictionary parsen, um von Keys-Reihenfolge unabhängig zu testen"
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

!NexLoggerTest methodsFor: 'tests' stamp: 'schorsch 23/Oct/2026, 5:44:04 pm (UTC)'!
testBlockEvaluationPerformance
	"Prüfen, ob Blöcke NUR ausgeführt werden, wenn das Level passt"
	| wasEvaluated |
	
	wasEvaluated := false.
	
	logger level: #ERROR.
	
	"Info ist unterhalb von Error, Block darf NICHT ausgeführt werden"
	logger info: [ (wasEvaluated := true) asString. ].
	self deny: wasEvaluated description: 'Block wurde ausgeführt, obwohl Level zu niedrig war!!!!'.

	"Jetzt testen wir den positiven Fall"
	logger error: [ (wasEvaluated := true) asString. ].
	self assert: wasEvaluated description: 'Block wurde nicht ausgeführt, obwohl Level passte.'.
	
! !

!NexLoggerTest methodsFor: 'tests' stamp: 'schorsch 23/Oct/2026, 5:50:41 pm (UTC)'!
testLogLevelFiltering
	"Prüfen, ob Level eingehalten werden"
	
	logger level: #INFO.
	
	logger info: 'Info Message'.
	logger debug: 'Debug Message'. "Sollte ignoriert werden"
	logger error: 'Error Message'.
	
	self assert: memoryAppender logs size equals: 2.
	self assert: (memoryAppender logs first includesSubString: 'Info Message').
	self assert: (memoryAppender logs last includesSubString: 'Error Message').
! !

!NexLoggerTest methodsFor: 'setUp/tearDown' stamp: 'schorsch 23/Oct/2026, 4:32:43 pm (UTC)'!
setUp
	super setUp.

	memoryAppender := NexMemoryAppender new.
	logger := NexLogger new.
	logger clearAppenders. "Standard Transcript entfernen"
	logger addAppender: memoryAppender.! !

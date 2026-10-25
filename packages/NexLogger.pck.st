'From Cuis7.9 [latest update: #8266] on 25 October 2026 at 7:28:04 pm'!
'Description '!
!provides: 'NexLogger' 1 5!
SystemOrganization addCategory: #NexLogger!
SystemOrganization addCategory: #'NexLogger-Formatter'!
SystemOrganization addCategory: #'NexLogger-Core'!
SystemOrganization addCategory: #'NexLogger-Appender'!
SystemOrganization addCategory: #'NexLogger-Lock'!
SystemOrganization addCategory: #'NexLogger-Formatters'!


!classDefinition: #NexLogAppender category: #'NexLogger-Appender'!
Object subclass: #NexLogAppender
	instanceVariableNames: 'name formatter'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLogger-Appender'!
!classDefinition: 'NexLogAppender class' category: #'NexLogger-Appender'!
NexLogAppender class
	instanceVariableNames: ''!

!classDefinition: #NexAsyncAppender category: #'NexLogger-Appender'!
NexLogAppender subclass: #NexAsyncAppender
	instanceVariableNames: 'targetAppender queue workerProcess'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLogger-Appender'!
!classDefinition: 'NexAsyncAppender class' category: #'NexLogger-Appender'!
NexAsyncAppender class
	instanceVariableNames: ''!

!classDefinition: #NexFileAppender category: #'NexLogger-Appender'!
NexLogAppender subclass: #NexFileAppender
	instanceVariableNames: 'fileEntry lockFile useLocking'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLogger-Appender'!
!classDefinition: 'NexFileAppender class' category: #'NexLogger-Appender'!
NexFileAppender class
	instanceVariableNames: ''!

!classDefinition: #NexMemoryAppender category: #'NexLogger-Appender'!
NexLogAppender subclass: #NexMemoryAppender
	instanceVariableNames: 'logs'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLogger-Appender'!
!classDefinition: 'NexMemoryAppender class' category: #'NexLogger-Appender'!
NexMemoryAppender class
	instanceVariableNames: ''!

!classDefinition: #NexTranscriptAppender category: #'NexLogger-Appender'!
NexLogAppender subclass: #NexTranscriptAppender
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLogger-Appender'!
!classDefinition: 'NexTranscriptAppender class' category: #'NexLogger-Appender'!
NexTranscriptAppender class
	instanceVariableNames: ''!

!classDefinition: #NexLogger category: #'NexLogger-Core'!
Object subclass: #NexLogger
	instanceVariableNames: 'level appenders'
	classVariableNames: 'DefaultLogger'
	poolDictionaries: ''
	category: 'NexLogger-Core'!
!classDefinition: 'NexLogger class' category: #'NexLogger-Core'!
NexLogger class
	instanceVariableNames: ''!

!classDefinition: #NexLogMessageFormatter category: #'NexLogger-Formatter'!
Object subclass: #NexLogMessageFormatter
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLogger-Formatter'!
!classDefinition: 'NexLogMessageFormatter class' category: #'NexLogger-Formatter'!
NexLogMessageFormatter class
	instanceVariableNames: ''!

!classDefinition: #NexDefaultLogFormatter category: #'NexLogger-Formatter'!
NexLogMessageFormatter subclass: #NexDefaultLogFormatter
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLogger-Formatter'!
!classDefinition: 'NexDefaultLogFormatter class' category: #'NexLogger-Formatter'!
NexDefaultLogFormatter class
	instanceVariableNames: ''!

!classDefinition: #NexJsonLogFormatter category: #'NexLogger-Formatter'!
NexLogMessageFormatter subclass: #NexJsonLogFormatter
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLogger-Formatter'!
!classDefinition: 'NexJsonLogFormatter class' category: #'NexLogger-Formatter'!
NexJsonLogFormatter class
	instanceVariableNames: ''!

!classDefinition: #NexLockFile category: #'NexLogger-Lock'!
Object subclass: #NexLockFile
	instanceVariableNames: 'fileEntry timeoutMilliseconds retryDelayMilliseconds staleTimeoutMilliseconds'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexLogger-Lock'!
!classDefinition: 'NexLockFile class' category: #'NexLogger-Lock'!
NexLockFile class
	instanceVariableNames: ''!


!NexLogAppender commentStamp: '<historical>' prior: 0!
Copyright 2026 Georg Hagn
SPDX-License-Identifier: Apache-2.0

I am the superclass of all appenders
!

!NexAsyncAppender commentStamp: '<historical>' prior: 0!
Copyright 2026 Georg Hagn
SPDX-License-Identifier: Apache-2.0

I am a Decorator Appender that provides non-blocking, asynchronous log processing.

I wrap an existing target appender (such as a NexFileAppender) and delegate writing operations to a dedicated background Process via a thread-safe SharedQueue. This prevents I/O latency from stalling high-throughput application threads or P2P message handlers.

Key Responsibilities & Operational Notes:
- Non-blocking logging for performance-critical execution paths.
- Background worker process management.
- Flush & Cleanup: Calling #flush or #stop ensures all queued log entries are written before process termination.

Example:
   | syncAppender asyncAppender |
   syncAppender := NexFileAppender newOn: ''server.log'' asFileReference.
   asyncAppender := NexAsyncLogAppender decorate: syncAppender.
   
   "Always flush/stop async appenders upon application shutdown"
   asyncAppender flush.
!

!NexFileAppender commentStamp: '<historical>' prior: 0!
Copyright 2026 Georg Hagn
SPDX-License-Identifier: Apache-2.0

I am a File-based Appender that writes formatted log records to a specified file on disk.

I follow an "Open-Write-Close" write strategy to ensure data persistence after every log invocation and to allow graceful integration with external log rotation utilities.

Key Features & Responsibilities:
- File Reference handling via Pharo/Squeak FileSystem API.
- Thread-safe or persistent file appending for background tasks.
- Support for plain text and JSON formatters.

Example:
   | appender |
   appender := NexFileAppender newOn: 'app.log' asFileEntry.
   appender formatter: NexJsonLogFormatter new.
!

!NexMemoryAppender commentStamp: '<historical>' prior: 0!
Copyright 2026 Georg Hagn
SPDX-License-Identifier: Apache-2.0

I am only for testing purposes. Do not use in Production!

!NexTranscriptAppender commentStamp: '<historical>' prior: 0!
Copyright 2026 Georg Hagn
SPDX-License-Identifier: Apache-2.0

I am an Appender that writes formatted log messages directly to the Smalltalk System Transcript.

I am ideal for interactive development, debugging, and immediate visual feedback within the image environment.

Public API and Key Messages:
- recordTag:message:payload: - Formats and writes a single log record to the Transcript followed by a carriage return.
- formatter: - Sets a custom log formatter (defaults to NexDefaultLogFormatter if unassigned).

Example:
   | appender |
   appender := NexTranscriptAppender new.
   appender recordTag: ''INFO'' message: ''Ready'' payload: nil.
!

!NexLogger commentStamp: '<historical>' prior: 0!
Copyright 2026 Georg Hagn
SPDX-License-Identifier: Apache-2.0

I am the central logger component of the NexUtils-Logging framework. 

I manage a collection of log appenders and control the current log level filtering. I support traditional string logging, lazy evaluation via block closures, and structured logging with payload key-value pairs (go's slog-style).

Public API and Key Messages:
- info: / warn: / error: / debug: / fatal: - Basic logging methods taking a String or Block.
- info:payload: (and level variants) - Structured logging taking message and payload (Dictionary or Array of Associations).
- level: - Sets the active log level (e.g. #DEBUG, #INFO, #WARN, #ERROR, #FATAL).
- addAppender: / removeAppender: - Configures log outputs.

Example:
   | log |
   log := NexLogger new.
   log info: 'Peer connected' payload: { #peerId -> ''node-42'' }.
!

!NexLogMessageFormatter commentStamp: '<historical>' prior: 0!
Copyright 2026 Georg Hagn
SPDX-License-Identifier: Apache-2.0

I format the message and payload to an applicable messageformat
!

!NexDefaultLogFormatter commentStamp: '<historical>' prior: 0!
Copyright 2026 Georg Hagn
SPDX-License-Identifier: Apache-2.0

I format log records into human-readable plain text strings.

I format messages into the default layout:
  [LEVEL] Message (key1=value1 key2=value2)

If no payload is provided, the parenthesized payload section is omitted.
!

!NexJsonLogFormatter commentStamp: '<historical>' prior: 0!
Copyright 2026 Georg Hagn
SPDX-License-Identifier: Apache-2.0

I format log records into single-line JSON strings suitable for machine processing and structured log collectors.

Output schema:
  {
    "level": "INFO",
    "unixTS": 1787671182,
    "message": "Peer connected",
    "payload": { "peerId": "node-42" }
  }

!

!NexLogAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 12:20:20 pm (UTC)'!
formatter
	"Answer the value of formatter"

	^ formatter ifNil: [ formatter := NexDefaultLogFormatter new ].
	! !

!NexLogAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 12:21:01 pm (UTC)'!
formatter: aFormatter
	"Set the value of formatter"

	formatter := aFormatter.
	! !

!NexLogAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 12:22:56 pm (UTC)'!
name

	^name.
	! !

!NexLogAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 11:40:28 am (UTC)'!
name: anObject
	"Set the value of name"

	name := anObject! !

!NexLogAppender methodsFor: 'initialization' stamp: 'schorsch 23/Oct/2026, 12:22:06 pm (UTC)'!
initialize 

	super initialize.
	
	name := self className.
	! !

!NexLogAppender methodsFor: 'action' stamp: 'schorsch 23/Oct/2026, 12:23:35 pm (UTC)'!
record: aMsg

	self subclassResponsibility.
	! !

!NexLogAppender methodsFor: 'action' stamp: 'schorsch 24/Oct/2026, 3:43:38 pm (UTC)'!
recordTag: aTag message: aString
	"Die Hauptmethode für Appender. Hier wird formatiert und dann geschrieben."
	| formattedString |
	
	formattedString := self formatter formatMessage: aString tag: aTag.
	self record: formattedString.
	! !

!NexLogAppender methodsFor: 'action' stamp: 'schorsch 24/Oct/2026, 4:56:40 pm (UTC)'!
recordTag: aTag message: aString payload: aDictionaryOrArray
	"Die Hauptmethode für Appender. Hier wird formatiert und dann geschrieben."
	| formattedString |

	formattedString := self formatter formatMessage: aString tag: aTag payload: aDictionaryOrArray.
	self record: formattedString.
	! !

!NexLogAppender methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 12:19:26 pm (UTC)'!
clearLog

	self subclassResponsibility.
	! !

!NexAsyncAppender methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 11:41:36 am (UTC)'!
clearLog

	targetAppender clearLog.
	! !

!NexAsyncAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 11:42:14 am (UTC)'!
flush
	| doneSemaphore |

	doneSemaphore := Semaphore new.
	
	"Wir schieben den 'Signal'-Block in die Queue.
	 Er reiht sich HINTER alle noch wartenden Log-Einträge ein."
	queue nextPut: [ doneSemaphore signal ].
	
	"Der Main-Thread wartet hier, bis der Worker beim Block angekommen ist."
	doneSemaphore wait.
	
	"Wenn wir hier sind, ist die Queue garantiert leer."
	^ self.
! !

!NexAsyncAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 11:37:25 am (UTC)'!
queue
	"Answer the value of queue"

	^ queue! !

!NexAsyncAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 11:48:05 am (UTC)'!
queue: aQueue
	"Set the value of queue"

	queue := aQueue.
	! !

!NexAsyncAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 11:37:25 am (UTC)'!
targetAppender
	"Answer the value of targetAppender"

	^ targetAppender! !

!NexAsyncAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 11:47:32 am (UTC)'!
targetAppender: anAppender
	"Set the value of targetAppender"

	targetAppender := anAppender.

	"Wir übernehmen den Namen des Targets für Debugging-Zwecke"
	name := 'Async -> ', anAppender name.

	
! !

!NexAsyncAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 11:37:25 am (UTC)'!
workerProcess
	"Answer the value of workerProcess"

	^ workerProcess! !

!NexAsyncAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 11:48:27 am (UTC)'!
workerProcess: aWorkerProcess
	"Set the value of workerProcess"

	workerProcess := aWorkerProcess.
	! !

!NexAsyncAppender methodsFor: 'private actions' stamp: 'schorsch 23/Oct/2026, 12:41:22 pm (UTC)'!
record: aFormattedString
	"Das ist der 'Hot Path'. Er muss extrem schnell sein.
	 Wir schieben den String nur in die Queue und kehren sofort zurück."
	
	queue nextPut: aFormattedString.! !

!NexAsyncAppender methodsFor: 'private actions' stamp: 'schorsch 23/Oct/2026, 12:42:11 pm (UTC)'!
startWorker
	"Startet den Hintergrundprozess, der die Queue abarbeitet."
	
	self stopWorker.
	
	workerProcess := [
		[ true ] whileTrue: [
			| entry |
			entry := queue next. "Wartet hier..."
			
			"TRICK: Wir prüfen, ob es ein Block ist (für flush) oder ein String (Log)"
			entry isBlock 
				ifTrue: [ 
					"Es ist ein Befehl (z.B. vom flush), einfach ausführen"
					entry value 
				]
				ifFalse: [ 
					"Es ist ein Log-Eintrag, ab zum Target damit"
					[ targetAppender record: entry ] 
						on: Error 
						do: [ :ex | Transcript show: 'AsyncLog Error: '; show: ex description; cr ]
				].
		]
	] forkAt: Processor userBackgroundPriority named: 'NexLogger Worker'.
! !

!NexAsyncAppender methodsFor: 'private actions' stamp: 'schorsch 23/Oct/2026, 11:44:39 am (UTC)'!
stopWorker

	workerProcess ifNotNil: [ 
		"Erst alles wegschreiben..."
		self flush.

		"Dann Prozess beenden"
		workerProcess terminate.
		workerProcess := nil.
	].
! !

!NexAsyncAppender methodsFor: 'initialization' stamp: 'schorsch 23/Oct/2026, 12:42:47 pm (UTC)'!
initialize

	super initialize.
	
	queue := SharedQueue new. 
	self startWorker.
	! !

!NexAsyncAppender class methodsFor: 'instance creation' stamp: 'schorsch 23/Oct/2026, 11:40:57 am (UTC)'!
decorate: anAppender
	"Erzeugt einen Async Wrapper um einen existierenden Appender"
	
	^ self new
		targetAppender: anAppender;
		formatter: anAppender formatter; "Wir übernehmen den Formatter des Originals"
		yourself.
		! !

!NexFileAppender methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 2:54:51 pm (UTC)'!
fileEntry
	"Answer the value of fileRef"

	^ fileEntry! !

!NexFileAppender methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 4:04:27 pm (UTC)'!
fileEntry: aFileEntryOrPath

	fileEntry := aFileEntryOrPath asFileEntry.
	lockFile := NexLockFile on: fileEntry.
! !

!NexFileAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 2:32:24 pm (UTC)'!
lockFile
	"Answer the value of lockFile"

	^ lockFile! !

!NexFileAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 2:34:19 pm (UTC)'!
lockFile: aLockFIle
	"Set the value of lockFile"

	lockFile := aLockFIle.
	! !

!NexFileAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 2:32:24 pm (UTC)'!
useLocking
	"Answer the value of useLocking"

	^ useLocking! !

!NexFileAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 2:35:07 pm (UTC)'!
useLocking: aBool
	"Set the value of useLocking"

	useLocking := aBool.
	! !

!NexFileAppender methodsFor: 'initialization' stamp: 'schorsch 24/Oct/2026, 2:54:06 pm (UTC)'!
initialize 

	super initialize.
	
	"Default: Logdatei im Working Directory"
	fileEntry :=self class defaultFileEntry .
	
	"Wichtig: Wir setzen hier explizit einen Default Formatter, 
	 damit wir keine Lazy Init im Getter brauchen."
	formatter := NexDefaultLogFormatter new.
	useLocking := false.
! !

!NexFileAppender methodsFor: 'logging' stamp: 'schorsch 24/Oct/2026, 2:52:44 pm (UTC)'!
clearLog
	"Implements ensureDelete"
	
	fileEntry exists ifTrue: [
		fileEntry delete.
	].

	
	! !

!NexFileAppender methodsFor: 'logging' stamp: 'schorsch 24/Oct/2026, 3:42:53 pm (UTC)'!
record: aFormattedString
	"Hier kommt jetzt der BEREITS FORMATIERTE String an."

	useLocking 
		ifTrue: [ lockFile critical: [ self writeToFile: aFormattedString ] ]
		ifFalse: [ self writeToFile: aFormattedString ]

! !

!NexFileAppender methodsFor: 'writing' stamp: 'schorsch 24/Oct/2026, 4:04:40 pm (UTC)'!
writeToFile: aFormattedString
	"Strategie: Open-Write-Close via Cuis UniFileStream (appendStreamDo:)"

	fileEntry assureExistence.
	fileEntry appendStreamDo: [ :stream | 
		stream nextPutAll: aFormattedString.
		stream newLine.
	]
! !

!NexFileAppender class methodsFor: 'initialization' stamp: 'schorsch 24/Oct/2026, 2:54:06 pm (UTC)'!
defaultFileEntry

	^ DirectoryEntry workingDirectory // 'tsfLogger.log'.
! !

!NexFileAppender class methodsFor: 'initialization' stamp: 'schorsch 24/Oct/2026, 3:55:05 pm (UTC)'!
newOn: aFileEntryOrPath

	^ self new 
		fileEntry: aFileEntryOrPath asFileEntry;
		yourself.
! !

!NexMemoryAppender methodsFor: 'initialization' stamp: 'schorsch 23/Oct/2026, 12:33:36 pm (UTC)'!
initialize

	super initialize.
	
	logs := OrderedCollection new.! !

!NexMemoryAppender methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 12:32:42 pm (UTC)'!
clearLog
! !

!NexMemoryAppender methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 12:34:58 pm (UTC)'!
record: aFormattedString

	logs add: aFormattedString.
	! !

!NexMemoryAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 12:34:01 pm (UTC)'!
logs
	"Answer the value of logs"

	^ logs! !

!NexMemoryAppender methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 12:34:34 pm (UTC)'!
logs: anItem
	"Set the value of logs"

	logs := anItem.
	! !

!NexTranscriptAppender methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 12:36:15 pm (UTC)'!
clearLog

! !

!NexTranscriptAppender methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 12:36:41 pm (UTC)'!
record: aRecord

	Transcript show: aRecord; cr; flush.
	! !

!NexLogger methodsFor: 'adding' stamp: 'schorsch 23/Oct/2026, 3:57:30 pm (UTC)'!
addAppender: anAppender

	appenders at: (anAppender name asSymbol) put: anAppender.! !

!NexLogger methodsFor: 'cleanup' stamp: 'schorsch 23/Oct/2026, 4:01:24 pm (UTC)'!
clearAppenders

	appenders removeAll.
	
	^ self.! !

!NexLogger methodsFor: 'cleanup' stamp: 'schorsch 23/Oct/2026, 4:05:31 pm (UTC)'!
removeAppender: anAppender  

	appenders removeKey: (anAppender name asSymbol) ifAbsent: [] .

	^ self.
	
! !

!NexLogger methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 4:15:05 pm (UTC)'!
debug: aMsgOrBlock

	(level <= self class debugLevel) ifTrue: [ 
		self logInternalWithTag: 'DEBUG' message: aMsgOrBlock value payload: nil.
	].

	^ self.
	! !

!NexLogger methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 4:14:44 pm (UTC)'!
debug: aMsgOrBlock payload: aPayload

	(level <= self class debugLevel) ifTrue: [ 
		self logInternalWithTag: 'DEBUG' message: aMsgOrBlock value payload: aPayload
	].

	^ self.
	
! !

!NexLogger methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 5:24:06 pm (UTC)'!
error: aMsgOrBlock

	(level <= self class errorLevel) ifTrue: [ 
		self logInternalWithTag: 'ERROR' message: aMsgOrBlock value payload: nil.
	].
	^ self.
	! !

!NexLogger methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 4:13:59 pm (UTC)'!
error: aMsgOrBlock payload: aPayload

	(level <= self class errorLevel) ifTrue: [ 
		self logInternalWithTag: 'ERROR' message: aMsgOrBlock value payload: aPayload
	].
	^ self.
	
! !

!NexLogger methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 4:13:34 pm (UTC)'!
fatal: aMsgOrBlock

	(level <= self class fatalLevel) ifTrue: [ 
		self logInternalWithTag: 'FATAL' message: aMsgOrBlock value payload: nil.
	].
	^ self.
	
! !

!NexLogger methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 4:13:08 pm (UTC)'!
fatal: aMsgOrBlock payload: aPayload

	(level <= self class fatalLevel) ifTrue: [ 
		self logInternalWithTag: 'FATAL' message: aMsgOrBlock value payload: aPayload
	].
	^ self.
	
! !

!NexLogger methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 4:11:34 pm (UTC)'!
info: aMsgOrBlock
	"Logs an INFO level message accompanied by structured payload data.
	
	aMsgOrBlock - A String or a zero-argument Block returning a String (lazy evaluation).
	aPayload    - A Dictionary or an Array of Associations (e.g. { #key -> 'val' }).
	
	Example:
	  logger info: 'Request processed' payload: { #durationMs -> 15 . #status -> 200 }"
	
	(level <= self class infoLevel) ifTrue: [ 
		self logInternalWithTag: 'INFO' message: aMsgOrBlock value payload: nil.
	].
	^ self.
	
! !

!NexLogger methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 4:11:02 pm (UTC)'!
info: aMsgOrBlock payload: aPayload

	(level <= self class infoLevel) ifTrue: [ 
		self logInternalWithTag: 'INFO' message: aMsgOrBlock value payload: aPayload 
	].
	
	^ self.
	! !

!NexLogger methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 4:05:58 pm (UTC)'!
warn: aMsgOrBlock
	
	(level <= self class warnLevel) ifTrue: [ 
		self logInternalWithTag: 'WARN' message: aMsgOrBlock value payload: nil.
	].
	^ self.
	
! !

!NexLogger methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 4:08:13 pm (UTC)'!
warn: aMsgOrBlock payload: aPayload
	
	(level <= self class warnLevel) ifTrue: [ 
		self logInternalWithTag: 'WARN' message: aMsgOrBlock value payload: aPayload
	].
	^ self.
	
! !

!NexLogger methodsFor: 'private' stamp: 'schorsch 23/Oct/2026, 4:15:37 pm (UTC)'!
handleError: aString
	"handle single message - override oder setze target via block"
	"Default: schreibe in Transcript (oder delegiere an inner-appender)"

	Transcript show: aString; cr. ! !

!NexLogger methodsFor: 'private' stamp: 'schorsch 23/Oct/2026, 5:27:29 pm (UTC)'!
logInternalWithTag: tagString message: msg payload: aDictionaryOrArray
	"Private - Delegates raw log data to all registered appenders. 
	Catches and handles errors thrown by individual appenders to protect the main execution path."
	
	appenders valuesDo: [ :each |
		[ 
		each recordTag: tagString message: msg payload: aDictionaryOrArray 
		] on: Error  do: [ :ex | 
			self handleError: 'Appender Error: ', ex description 
		] 
	].
		
! !

!NexLogger methodsFor: 'initialization' stamp: 'schorsch 23/Oct/2026, 4:12:06 pm (UTC)'!
formatter: aFormatter
	"Helper: Setzt den Formatter für ALLE aktuellen Appender (Convenience)"
	
	appenders do: [ :each | each formatter: aFormatter ].
! !

!NexLogger methodsFor: 'initialization' stamp: 'schorsch 23/Oct/2026, 4:10:38 pm (UTC)'!
initialize

	super initialize.
	
	level := self class infoLevel.
	appenders := IdentityDictionary new.

	^ self.! !

!NexLogger methodsFor: 'formatting' stamp: 'schorsch 23/Oct/2026, 4:12:42 pm (UTC)'!
formatMessage: msg tag: tagString

	"Standardformat: [TAG] message (ohne Timestamp; Timestamp kann hier ergänzt werden)"
	^ '[' , tagString , '] ' , msg.
	
! !

!NexLogger methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 3:58:07 pm (UTC)'!
appenders
	"Answer the value of appenders"

	^ appenders! !

!NexLogger methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 3:58:26 pm (UTC)'!
appenders: anAppender
	"Set the value of appenders"

	appenders := anAppender.
	! !

!NexLogger methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 3:58:07 pm (UTC)'!
level
	"Answer the value of level"

	^ level! !

!NexLogger methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 5:00:20 pm (UTC)'!
level: aLevelSymbol
	"aLevelSymbol kann sein: [ #DEBUG | #INFO | #WARN | #ERROR | #FATAL ]"
	
	level := #( #DEBUG #INFO #WARN #ERROR #FATAL ) 
		indexOf: aLevelSymbol ifAbsent: [ 20 "Fallback INFO" ].
	level := level * 10.

"
	| selector val |

	selector := (aLevelSymbol asString asLowercase , 'Level') asSymbol.
	[ 
		val := (self class perform: selector). 
		level := val .
	] on: MessageNotUnderstood do: [ 
		self handleError: MessageNotUnderstood.
	] .
"
! !

!NexLogger class methodsFor: 'error level' stamp: 'schorsch 23/Oct/2026, 12:26:25 pm (UTC)'!
debugLevel

	^ 10.! !

!NexLogger class methodsFor: 'error level' stamp: 'schorsch 23/Oct/2026, 3:53:14 pm (UTC)'!
errorLevel

	^ 40.! !

!NexLogger class methodsFor: 'error level' stamp: 'schorsch 23/Oct/2026, 3:53:41 pm (UTC)'!
fatalLevel

	^ 50.
	
! !

!NexLogger class methodsFor: 'error level' stamp: 'schorsch 23/Oct/2026, 3:55:42 pm (UTC)'!
infoLevel

	^ 20.
	! !

!NexLogger class methodsFor: 'error level' stamp: 'schorsch 23/Oct/2026, 3:56:37 pm (UTC)'!
warnLevel

	^ 30.
! !

!NexLogger class methodsFor: 'instance creation' stamp: 'schorsch 24/Oct/2026, 5:03:53 pm (UTC)'!
default

	^ DefaultLogger ifNil: [ DefaultLogger := self new ]

! !

!NexLogger class methodsFor: 'instance creation' stamp: 'schorsch 24/Oct/2026, 4:48:45 pm (UTC)'!
initialize
	"Wird beim Laden des Pakets oder Image-Start aufgerufen"

	self reset! !

!NexLogger class methodsFor: 'instance creation' stamp: 'schorsch 24/Oct/2026, 5:01:56 pm (UTC)'!
new

	^ (super new) 
		addAppender: NexTranscriptAppender new;
		yourself.

! !

!NexLogger class methodsFor: 'instance creation' stamp: 'schorsch 24/Oct/2026, 4:48:23 pm (UTC)'!
reset

	DefaultLogger := nil.! !

!NexLogger class methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 3:52:51 pm (UTC)'!
error: aStringOrBlock

    DefaultLogger error: aStringOrBlock.
! !

!NexLogger class methodsFor: 'logging' stamp: 'schorsch 23/Oct/2026, 3:55:19 pm (UTC)'!
info: aStringOrBlock

    DefaultLogger info: aStringOrBlock.

! !

!NexLogger class methodsFor: 'accessing' stamp: 'schorsch 23/Oct/2026, 3:51:34 pm (UTC)'!
default: aLogger

    DefaultLogger := aLogger! !

!NexLogMessageFormatter methodsFor: 'formatting' stamp: 'schorsch 23/Oct/2026, 11:52:45 am (UTC)'!
formatMessage: msg tag: tagString

	self subclassResponsibility! !

!NexLogMessageFormatter methodsFor: 'formatting' stamp: 'schorsch 23/Oct/2026, 11:53:19 am (UTC)'!
formatMessage: msg tag: tagString payload: aPayload 

	^ self subclassResponsibility
! !

!NexLogMessageFormatter methodsFor: 'formatting' stamp: 'schorsch 23/Oct/2026, 11:54:00 am (UTC)'!
payloadAsDictionary: aPayload
	"Private - Normalizes various payload input types into a standard Dictionary.
	Handles nil, existing Dictionaries, and Arrays of Associations."
	
	aPayload ifNil: [ ^ Dictionary new ].
	(aPayload isKindOf: Dictionary) ifTrue: [ ^ aPayload ].
	(aPayload isCollection) ifTrue: [ ^ Dictionary newFrom: aPayload ].

	^ Dictionary new at: #data put: aPayload; yourself.
	! !

!NexDefaultLogFormatter methodsFor: 'formatting' stamp: 'schorsch 23/Oct/2026, 5:47:11 pm (UTC)'!
formatMessage: msg tag: tagString
	
	"Standardformat: [TAG] message (ohne Timestamp; Timestamp kann hier ergänzt werden)"
	^ '[' , tagString , '] ' , msg.
! !

!NexDefaultLogFormatter methodsFor: 'formatting' stamp: 'schorsch 23/Oct/2026, 8:34:04 pm (UTC)'!
formatMessage: msg tag: tagString payload: aPayload
	| stream payloadDict |
	
	payloadDict := self payloadAsDictionary: aPayload.
	
	stream := String new writeStream.
	stream 
		nextPut: $[;
		nextPutAll: tagString;
		nextPutAll: '] ';
		nextPutAll: msg.

	payloadDict ifNotEmpty: [
		stream nextPutAll: ' ('.
		payloadDict keysAndValuesDo: [ :key :val |
			stream 
				nextPutAll: key asString;
				nextPut: $=;
				print: val;
				nextPutAll: ' ' ].
		"Letztes Leerzeichen entfernen und Klammer schließen"
		stream position: stream position - 1.
		stream nextPut: $) ].

	^ stream contents! !

!NexJsonLogFormatter methodsFor: 'formatting' stamp: 'schorsch 23/Oct/2026, 2:21:55 pm (UTC)'!
formatMessage: msg tag: tagString
	| dict |
	
	dict := Dictionary new.
	dict 
		at: 'level' put: tagString;
		at: 'unixTS' put: DateAndTime now unixTimeSeconds ;
		at: 'message' put: msg.
	
	^ Json render: dict.! !

!NexJsonLogFormatter methodsFor: 'formatting' stamp: 'schorsch 23/Oct/2026, 2:30:29 pm (UTC)'!
formatMessage: msg tag: tagString payload: aPayload
	| dict payloadDict |
	
	payloadDict := self payloadAsDictionary: aPayload.
	
	dict := Dictionary new.
	dict 
		at: 'level' put: tagString;
		at: 'unixTS' put: DateAndTime now unixTimeSeconds; 
		at: 'message' put: msg.

	payloadDict ifNotEmpty: [ 
		dict at: 'payload' put: payloadDict ].

	^ Json render: dict.

! !

!NexLockFile methodsFor: 'mutual exclusion' stamp: 'schorsch 24/Oct/2026, 4:11:09 pm (UTC)'!
critical: aBlock

	"Führt aBlock aus, während die Lock-Datei existiert (mit Timeout/Retry)"
	self obtainLock.
	
	^ [ aBlock value ] ensure: [ self releaseLock ]! !

!NexLockFile methodsFor: 'api processes' stamp: 'schorsch 24/Oct/2026, 4:41:34 pm (UTC)'!
currentProcessId
    "Eindeutige ID der aktuellen Smalltalk-Session / des Smalltalk-Prozesses"

    ^ Processor activeProcess hash printString , '-' , Time millisecondClockValue printString.! !

!NexLockFile methodsFor: 'writing' stamp: 'schorsch 24/Oct/2026, 3:32:43 pm (UTC)'!
checkAndCleanStaleLock
	"Falls das Lock verwaist ist, löschen wir es sicherheitshalber"
	
	self isStale ifTrue: [
		[ fileEntry exists ifTrue: [fileEntry delete.] ] 
			on: Error 
			do: [ :ex | "Falls ein anderer Prozess das Lock exakt im selben Moment gelöscht hat" ] ]
! !

!NexLockFile methodsFor: 'writing' stamp: 'schorsch 24/Oct/2026, 3:32:43 pm (UTC)'!
obtainLock
	| startTime delay |
	
	startTime := DateAndTime now.
	delay := Delay forMilliseconds: retryDelayMilliseconds.

	[ self isLocked ] whileTrue: [
		"1. Verwaiste Locks automatisch aufräumen"
		self checkAndCleanStaleLock.
		
		"2. Auf normales Timeout prüfen"
		((DateAndTime now - startTime) milliSeconds > timeoutMilliseconds) ifTrue: [ 
			Error signal: ('Could not obtain file lock for {1} within {2} ms' 
				format: { fileEntry fullName . timeoutMilliseconds }) ].
				
		delay wait ].

	self writeLockFile
! !

!NexLockFile methodsFor: 'writing' stamp: 'schorsch 24/Oct/2026, 3:32:43 pm (UTC)'!
releaseLock

	fileEntry exists ifTrue: [
		fileEntry delete.
	].
	! !

!NexLockFile methodsFor: 'writing' stamp: 'schorsch 24/Oct/2026, 4:40:49 pm (UTC)'!
writeLockFile

	[ 
	fileEntry forceWriteStreamDo: [ :stream |
		stream 
			nextPutAll: 'locked by Cuis (squeak) Process: ';
			nextPutAll: Processor activeProcess name asString;
			nextPutAll: ' [ID: ';
			nextPutAll: self currentProcessId;
			nextPutAll: '] at ';
			nextPutAll: DateAndTime now asString
		]
	] on: Error do: [ :ex |
		Error signal: 'Failed to write lock file: ', ex description
	].
! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 3:33:22 pm (UTC)'!
fileEntry
	"Answer the value of fileReference"

	^ fileEntry! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 4:03:31 pm (UTC)'!
fileEntry: aFileReference
	"Akzeptiert sowohl String-Pfade als auch FileReference-Objekte"

	fileEntry := aFileReference .
	fileEntry isDirectoryEntry ifTrue: [ 
		fileEntry := fileEntry / 'process.lock' ]
	ifFalse: [ 
		(fileEntry extension = 'lock') ifFalse: [ 
			fileEntry := (fileEntry pathName , '.lock') asFileEntry ] ].
	
	! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 3:32:43 pm (UTC)'!
lockFileReference

	^ fileEntry! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:41:56 am (UTC)'!
retryDelayMilliseconds
	"Answer the value of retryDelayMilliseconds"

	^ retryDelayMilliseconds! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:41:56 am (UTC)'!
retryDelayMilliseconds: anObject
	"Set the value of retryDelayMilliseconds"

	retryDelayMilliseconds := anObject! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:41:56 am (UTC)'!
staleTimeoutMilliseconds
	"Answer the value of staleTimeoutMilliseconds"

	^ staleTimeoutMilliseconds! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:41:56 am (UTC)'!
staleTimeoutMilliseconds: anObject
	"Set the value of staleTimeoutMilliseconds"

	staleTimeoutMilliseconds := anObject! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:41:56 am (UTC)'!
timeoutMilliseconds
	"Answer the value of timeoutMilliseconds"

	^ timeoutMilliseconds! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:41:56 am (UTC)'!
timeoutMilliseconds: anObject
	"Set the value of timeoutMilliseconds"

	timeoutMilliseconds := anObject! !

!NexLockFile methodsFor: 'initialization' stamp: 'schorsch 24/Oct/2026, 1:47:00 pm (UTC)'!
initialize

	super initialize.
	timeoutMilliseconds := 5000. "Default: 5 Sekunden Timeout"
	retryDelayMilliseconds := 10. "Default: 10ms Pause zwischen Versuchen"
	staleTimeoutMilliseconds := 30000. "Max. Alter eines Locks bevor es gelöscht wird (30s)"! !

!NexLockFile methodsFor: 'testing' stamp: 'schorsch 24/Oct/2026, 3:32:43 pm (UTC)'!
isLocked

	^ fileEntry exists! !

!NexLockFile methodsFor: 'testing' stamp: 'schorsch 24/Oct/2026, 3:32:43 pm (UTC)'!
isStale
	"Prüft, ob die Lock-Datei existiert und älter als das Stale-Timeout ist"
	| modTime |
	
	fileEntry exists ifFalse: [ ^ false ].
	
	modTime := fileEntry modificationTime.
	^ (DateAndTime now - modTime) milliSeconds > staleTimeoutMilliseconds
! !

!NexLockFile class methodsFor: 'instance creation' stamp: 'schorsch 24/Oct/2026, 4:03:45 pm (UTC)'!
on: aFileEntryOrPath

	^ self new
		fileEntry: aFileEntryOrPath asFileEntry;
		yourself.
		! !

!NexLockFile class methodsFor: 'instance creation' stamp: 'schorsch 24/Oct/2026, 4:00:40 pm (UTC)'!
on: aFileEntryOrPath timeout: aDuration

	^ self new
		fileEntry: aFileEntryOrPath asFileEntry;
		timeoutMilliseconds: aDuration milliSeconds;
		yourself.
		! !
NexLogger initialize!

'From Cuis7.9 [latest update: #8266] on 19 October 2026 at 10:35:09 pm'!
'Description '!
!provides: 'NexCore' 1 1!
!requires: 'Cuis-Base' 79 8266 nil!
SystemOrganization addCategory: #'NexCore-LockFile'!


!classDefinition: #NexLockFile category: #'NexCore-LockFile'!
Object subclass: #NexLockFile
	instanceVariableNames: 'fileReference timeoutMilliseconds retryDelayMilliseconds staleTimeoutMilliseconds'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexCore-LockFile'!
!classDefinition: 'NexLockFile class' category: #'NexCore-LockFile'!
NexLockFile class
	instanceVariableNames: ''!


!NexLockFile methodsFor: 'initialization' stamp: 'schorsch 19/Oct/2026, 8:29:24 pm (UTC)'!
initialize

	super initialize.
	
	timeoutMilliseconds := self class defaultTimeoutMilliseconds.
	retryDelayMilliseconds := self class defaultRetryDelayMilliseconds. 
	staleTimeoutMilliseconds := self class defaultStaleTimeoutMilliseconds.! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 19/Oct/2026, 8:14:24 pm (UTC)'!
fileReference
	"Answer the value of fileReference"

	^ fileReference! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 19/Oct/2026, 8:15:38 pm (UTC)'!
fileReference: aFileReference
	"Answer the value of fileReference"

	^ fileReference! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 19/Oct/2026, 8:30:15 pm (UTC)'!
isLocked

	^ fileReference exists! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 19/Oct/2026, 8:30:51 pm (UTC)'!
isStale
	"Prüft, ob die Lock-Datei existiert und älter als das Stale-Timeout ist"
	| modTime |
	
	fileReference exists ifFalse: [ ^ false ].
	
	modTime := fileReference modificationTime.
	^ (DateAndTime now - modTime) milliSeconds > staleTimeoutMilliseconds
! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 19/Oct/2026, 8:14:24 pm (UTC)'!
retryDelayMilliseconds
	"Answer the value of retryDelayMilliseconds"

	^ retryDelayMilliseconds! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 19/Oct/2026, 8:14:24 pm (UTC)'!
retryDelayMilliseconds: anObject
	"Set the value of retryDelayMilliseconds"

	retryDelayMilliseconds := anObject! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 19/Oct/2026, 8:14:24 pm (UTC)'!
staleTimeoutMilliseconds
	"Answer the value of staleTimeoutMilliseconds"

	^ staleTimeoutMilliseconds! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 19/Oct/2026, 8:14:24 pm (UTC)'!
staleTimeoutMilliseconds: anObject
	"Set the value of staleTimeoutMilliseconds"

	staleTimeoutMilliseconds := anObject! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 19/Oct/2026, 8:14:24 pm (UTC)'!
timeoutMilliseconds
	"Answer the value of timeoutMilliseconds"

	^ timeoutMilliseconds! !

!NexLockFile methodsFor: 'accessing' stamp: 'schorsch 19/Oct/2026, 8:14:24 pm (UTC)'!
timeoutMilliseconds: anObject
	"Set the value of timeoutMilliseconds"

	timeoutMilliseconds := anObject! !

!NexLockFile class methodsFor: 'defaults' stamp: 'schorsch 19/Oct/2026, 8:29:00 pm (UTC)'!
defaultRetryDelayMilliseconds

	^ 10. "Default: 10ms Pause zwischen Versuchen"
! !

!NexLockFile class methodsFor: 'defaults' stamp: 'schorsch 19/Oct/2026, 8:27:06 pm (UTC)'!
defaultStaleTimeoutMilliseconds

	^ ​30000. "Max. Alter eines Locks bevor es gelöscht wird (30s)"! !

!NexLockFile class methodsFor: 'defaults' stamp: 'schorsch 19/Oct/2026, 8:24:45 pm (UTC)'!
defaultTimeoutMilliseconds

	^ 5000. "Default: 5 Sekunden Timeout"

! !

!NexLockFile class methodsFor: 'instance creation' stamp: 'schorsch 19/Oct/2026, 8:14:54 pm (UTC)'!
on: aFileReference

	^ self new
		fileReference: aFileReference;
		yourself! !

!NexLockFile class methodsFor: 'instance creation' stamp: 'schorsch 19/Oct/2026, 8:19:57 pm (UTC)'!
on: aFileReference timeout: aDuration

	^ self new
		fileReference: aFileReference;
		timeoutMilliseconds: aDuration milliSeconds;
		yourself! !

'From Cuis7.9 [latest update: #8266] on 26 October 2026 at 9:51:07 am'!
'Description '!
!provides: 'NexCache' 1 3!
!requires: 'Cuis-Base' 79 8266 nil!
!requires: 'JSON' 1 29 nil!
SystemOrganization addCategory: #NexCache!
SystemOrganization addCategory: #'NexCache-LRUCache'!


!classDefinition: #NexLRUCache category: #'NexCache-LRUCache'!
Object subclass: #NexLRUCache
	instanceVariableNames: 'capacity ttl cache mutex list cleanupProcess'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexCache-LRUCache'!
!classDefinition: 'NexLRUCache class' category: #'NexCache-LRUCache'!
NexLRUCache class
	instanceVariableNames: ''!

!classDefinition: #NexLRUList category: #'NexCache-LRUCache'!
Object subclass: #NexLRUList
	instanceVariableNames: 'head tail size'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexCache-LRUCache'!
!classDefinition: 'NexLRUList class' category: #'NexCache-LRUCache'!
NexLRUList class
	instanceVariableNames: ''!

!classDefinition: #NexLRUNode category: #'NexCache-LRUCache'!
Object subclass: #NexLRUNode
	instanceVariableNames: 'key value expiresAt previous next'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexCache-LRUCache'!
!classDefinition: 'NexLRUNode class' category: #'NexCache-LRUCache'!
NexLRUNode class
	instanceVariableNames: ''!


!NexLRUCache commentStamp: '<historical>' prior: 0!
LRUCache is a lightweight, thread-safe, zero-dependency RU (Least Recently Used) Cache with TTL (Time-To-Live) expiration, loader pattern support, and JSON persistence.
!

!NexLRUCache methodsFor: 'cleanup' stamp: 'schorsch 25/Oct/2026, 4:45:44 pm (UTC)'!
cleanupExpiredEntries

	mutex critical: [
		cache valuesDo: [ :node |
			node isExpired ifTrue: [ self basicRemove: node ] 
		]
	]! !

!NexLRUCache methodsFor: 'cleanup' stamp: 'schorsch 25/Oct/2026, 4:53:09 pm (UTC)'!
startCleanupEvery: aDuration

	self stopCleanup.
	cleanupProcess := [
		[ true ] whileTrue: [
			aDuration asDelay wait.
			self cleanupExpiredEntries ]
	] forkNamed: 'NexLRUCache-Cleanup'.
! !

!NexLRUCache methodsFor: 'cleanup' stamp: 'schorsch 25/Oct/2026, 4:45:16 pm (UTC)'!
stopCleanup

	cleanupProcess ifNotNil: [
		cleanupProcess terminate.
		cleanupProcess := nil ]
! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 25/Oct/2026, 4:37:06 pm (UTC)'!
at: aKey

	^ mutex critical: [
		cache at: aKey ifPresent: [ :node |
			node isExpired ifTrue: [
				self basicRemove: node.
				nil .
			] ifFalse: [
				list moveToFront: node.
				node value. 
			] 
		] 
	]
! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 8:02:46 pm (UTC)'!
at: aKey ifAbsentPut: aBlock
	| val |
	
	(self at: aKey) ifNotNil: [ :cachedVal | ^ cachedVal ].
	
	"Loader ausführen (außerhalb des Mutex, um Locks kurz zu halten)"
	val := aBlock value.
	val ifNotNil: [ self at: aKey put: val ].
	^ val! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 25/Oct/2026, 3:14:22 pm (UTC)'!
at: aKey ifAbsentPut: aBlock fallback: fallbackValue

	^ [ self at: aKey ifAbsentPut: aBlock ]
		on: Error
		do: [ :ex | fallbackValue ]! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 25/Oct/2026, 7:52:12 am (UTC)'!
at: aKey put: aValue

	^ mutex critical: [
		| node |

		node := cache at: aKey ifAbsent: [ nil ].
		node ifNotNil: [
			node value: aValue.
			node expiresAt: DateAndTime now + ttl.
			list moveToFront: node.
			^ aValue 
		].

		"Kapazität prüfen und ältestes Element auswerfen"
		cache size >= capacity ifTrue: [
			list removeLast ifNotNil: [ :oldest | 
				cache removeKey: oldest key ifAbsent: [] 
			]
		].

		node := NexLRUNode new
			key: aKey;
			value: aValue;
			expiresAt: DateAndTime now + ttl;
			yourself.

		list addFirst: node.
		
		cache at: aKey put: node.
		aValue 
	]
	! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:57:50 pm (UTC)'!
cache
	"Answer the value of cache"

	^ cache! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 26/Oct/2026, 7:55:47 am (UTC)'!
cache: aCacheObject
	"Set the value of cache"

	cache := aCacheObject! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:57:50 pm (UTC)'!
capacity
	"Answer the value of capacity"

	^ capacity! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 26/Oct/2026, 7:56:08 am (UTC)'!
capacity: aCapacity
	"Set the value of capacity"

	capacity := aCapacity! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 25/Oct/2026, 6:36:10 am (UTC)'!
list
	"Answer the value of list"

	^ list! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 26/Oct/2026, 7:56:21 am (UTC)'!
list: aList
	"Set the value of list"

	list := aList! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:57:50 pm (UTC)'!
mutex
	"Answer the value of mutex"

	^ mutex! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 26/Oct/2026, 7:56:32 am (UTC)'!
mutex: aMutexObject
	"Set the value of mutex"

	mutex := aMutexObject! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 25/Oct/2026, 3:12:08 pm (UTC)'!
size

	^ mutex critical: [ cache size ]

! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:57:50 pm (UTC)'!
ttl
	"Answer the value of ttl"

	^ ttl! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 8:16:38 pm (UTC)'!
ttl: aDuration
	"Set the value of ttl"

	ttl := aDuration! !

!NexLRUCache methodsFor: 'initialization' stamp: 'schorsch 25/Oct/2026, 6:32:26 am (UTC)'!
initializeCapacity: aNumber ttl: aDuration

	capacity := aNumber.
	ttl := aDuration.
	cache := Dictionary new.
	list := NexLRUList new.
	mutex := Mutex new.! !

!NexLRUCache methodsFor: 'removal' stamp: 'schorsch 25/Oct/2026, 6:33:21 am (UTC)'!
basicRemove: aNode

	list remove: aNode.
	cache removeKey: aNode key ifAbsent: [].! !

!NexLRUCache methodsFor: 'removal' stamp: 'schorsch 25/Oct/2026, 3:25:56 pm (UTC)'!
removeAll

	mutex critical: [ 
		cache removeAll. 
		list initialize 
	]! !

!NexLRUCache methodsFor: 'removal' stamp: 'schorsch 25/Oct/2026, 3:07:58 pm (UTC)'!
removeKey: aKey

	^ self removeKey: aKey ifAbsent: [ nil ]
! !

!NexLRUCache methodsFor: 'removal' stamp: 'schorsch 25/Oct/2026, 3:08:48 pm (UTC)'!
removeKey: aKey ifAbsent: aBlock

	^ mutex critical: [
		cache at: aKey ifPresent: [ :node |
			| val |
			val := node value.
			self basicRemove: node.
			val 
		] ifAbsent: [ aBlock value ] 
	]
! !

!NexLRUCache methodsFor: 'testing' stamp: 'schorsch 25/Oct/2026, 3:11:39 pm (UTC)'!
includesKey: aKey

	^ mutex critical: [
		cache at: aKey ifPresent: [ :node | 
			node isExpired not 
		] ifAbsent: [ false ] 
	]! !

!NexLRUCache methodsFor: 'testing' stamp: 'schorsch 25/Oct/2026, 3:11:02 pm (UTC)'!
isEmpty

	^ self size = 0
! !

!NexLRUCache methodsFor: 'enumeration' stamp: 'schorsch 25/Oct/2026, 3:13:12 pm (UTC)'!
keys

	^ mutex critical: [
		| validKeys |
		validKeys := OrderedCollection new.
		cache valuesDo: [ :node |
			node isExpired ifFalse: [ validKeys add: node key ] 
		].
		validKeys 
	]! !

!NexLRUCache methodsFor: 'objects from disk' stamp: 'schorsch 25/Oct/2026, 3:50:22 pm (UTC)'!
loadFromFile: aFilename
	| fileEntry fileStream rawEntries |

	fileEntry := aFilename asFileEntry.
	fileEntry exists ifFalse: [ ^ self ].

	fileStream := fileEntry readStream.
	rawEntries := [ Json readFrom: fileStream ]
		ensure: [ fileStream close ].

	mutex critical: [
		self removeAll.
		rawEntries do: [ :dict |
			| expiresAtString expiresAt |
			expiresAtString := dict at: 'expiresAt'.
			expiresAt := DateAndTime fromString: expiresAtString.

			DateAndTime now < expiresAt ifTrue: [
				| key val node |
				key := dict at: 'key'.
				val := dict at: 'value'.
				node := NexLRUNode new
					key: key;
					value: val;
					expiresAt: expiresAt;
					yourself.
				list addFirst: node.
				cache at: key put: node ] ] ]
	! !

!NexLRUCache methodsFor: 'objects from disk' stamp: 'schorsch 25/Oct/2026, 3:49:27 pm (UTC)'!
saveToFile: aFilename
	| entries jsonString fileStream |

	entries := mutex critical: [
		| listEntries |
		listEntries := OrderedCollection new.
		cache valuesDo: [ :node |
			node isExpired ifFalse: [
				listEntries add: (Dictionary new
					at: 'key' put: node key;
					at: 'value' put: node value;
					at: 'expiresAt' put: node expiresAt printString;
					yourself) ] ].
		listEntries ].

	jsonString := Json render: entries.

	fileStream := aFilename asFileEntry writeStream.
	[ fileStream nextPutAll: jsonString ]
		ensure: [ fileStream close ]
! !

!NexLRUList methodsFor: 'initialization' stamp: 'schorsch 26/Oct/2026, 8:01:20 am (UTC)'!
initialize

	super initialize.
	size := 0.
	
	"create a dummy sentinel-node erstellen"
	head := NexLRUNode new.
	tail := NexLRUNode new.
	
	"connect head and tail each together"
	head next: tail.
	tail previous: head.! !

!NexLRUList methodsFor: 'moving' stamp: 'schorsch 26/Oct/2026, 8:01:46 am (UTC)'!
addFirst: aNode
	"Inserts a node directly after the 'head' sentinel (Most Recently Used)"

	aNode next: head next.
	aNode previous: head.

	head next previous: aNode.
	head next: aNode.

	size := size + 1.

	^ aNode! !

!NexLRUList methodsFor: 'moving' stamp: 'schorsch 26/Oct/2026, 8:02:06 am (UTC)'!
moveToFront: aNode
	"Moves an existing node to the front (MRU)"
	
	self remove: aNode.
	self addFirst: aNode.! !

!NexLRUList methodsFor: 'moving' stamp: 'schorsch 26/Oct/2026, 8:02:28 am (UTC)'!
remove: aNode
	"Disconnects any specified node from the list"
	
	| prevNode nextNode |

	prevNode := aNode previous.
	nextNode := aNode next.
	
	prevNode ifNotNil: [ prevNode next: nextNode ].
	nextNode ifNotNil: [ nextNode previous: prevNode ].
	
	aNode previous: nil.
	aNode next: nil.
	size := size - 1.
	
	^ aNode
! !

!NexLRUList methodsFor: 'moving' stamp: 'schorsch 26/Oct/2026, 8:02:50 am (UTC)'!
removeLast
	"Removes the oldest element immediately preceding the 'tail' sentinel (Least Recently Used)"

	size = 0 ifTrue: [ ^ nil ].
	^ self remove: tail previous! !

!NexLRUList methodsFor: 'accessing' stamp: 'schorsch 25/Oct/2026, 6:23:19 am (UTC)'!
head
	"Answer the value of head"

	^ head! !

!NexLRUList methodsFor: 'accessing' stamp: 'schorsch 26/Oct/2026, 7:58:25 am (UTC)'!
head: aNode
	"Set the value of head"

	head := aNode! !

!NexLRUList methodsFor: 'accessing' stamp: 'schorsch 26/Oct/2026, 7:58:37 am (UTC)'!
size: aSize
	"Set the value of size"

	size := aSize! !

!NexLRUList methodsFor: 'accessing' stamp: 'schorsch 25/Oct/2026, 6:23:19 am (UTC)'!
tail
	"Answer the value of tail"

	^ tail! !

!NexLRUList methodsFor: 'accessing' stamp: 'schorsch 26/Oct/2026, 7:58:48 am (UTC)'!
tail: aNode
	"Set the value of tail"

	tail := aNode! !

!NexLRUNode methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 8:26:14 pm (UTC)'!
expiresAt
	"Answer the value of expiresAt"

	^ expiresAt! !

!NexLRUNode methodsFor: 'accessing' stamp: 'schorsch 26/Oct/2026, 8:03:24 am (UTC)'!
expiresAt: aDateTime
	"Set the value of expiresAt"

	expiresAt := aDateTime! !

!NexLRUNode methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 8:26:14 pm (UTC)'!
key
	"Answer the value of key"

	^ key! !

!NexLRUNode methodsFor: 'accessing' stamp: 'schorsch 26/Oct/2026, 8:03:34 am (UTC)'!
key: aKey
	"Set the value of key"

	key := aKey! !

!NexLRUNode methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 8:26:14 pm (UTC)'!
next
	"Answer the value of next"

	^ next! !

!NexLRUNode methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 8:27:02 pm (UTC)'!
next: aNode
	"Set the value of next"

	next := aNode! !

!NexLRUNode methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 8:26:14 pm (UTC)'!
previous
	"Answer the value of previous"

	^ previous! !

!NexLRUNode methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 8:26:45 pm (UTC)'!
previous: aNode
	"Set the value of previous"

	previous := aNode.
	! !

!NexLRUNode methodsFor: 'accessing' stamp: 'schorsch 25/Oct/2026, 2:56:44 pm (UTC)'!
value

	^value.! !

!NexLRUNode methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 8:26:14 pm (UTC)'!
value: anObject
	"Set the value of value"

	value := anObject! !

!NexLRUNode methodsFor: 'testing' stamp: 'schorsch 24/Oct/2026, 8:27:51 pm (UTC)'!
isExpired

	expiresAt ifNil: [ ^ false ].

	^ DateAndTime now > expiresAt! !

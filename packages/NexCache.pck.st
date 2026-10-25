'From Cuis7.9 [latest update: #8266] on 25 October 2026 at 6:15:28 pm'!
'Description '!
!provides: 'NexCache' 1 2!
SystemOrganization addCategory: 'NexCache'!
SystemOrganization addCategory: 'NexCache-LRUCache'!


!classDefinition: #NexLRUCache category: 'NexCache-LRUCache'!
Object subclass: #NexLRUCache
	instanceVariableNames: 'capacity ttl cache mutex list cleanupProcess'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexCache-LRUCache'!
!classDefinition: 'NexLRUCache class' category: 'NexCache-LRUCache'!
NexLRUCache class
	instanceVariableNames: ''!

!classDefinition: #NexLRUList category: 'NexCache-LRUCache'!
Object subclass: #NexLRUList
	instanceVariableNames: 'head tail size'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexCache-LRUCache'!
!classDefinition: 'NexLRUList class' category: 'NexCache-LRUCache'!
NexLRUList class
	instanceVariableNames: ''!

!classDefinition: #NexLRUNode category: 'NexCache-LRUCache'!
Object subclass: #NexLRUNode
	instanceVariableNames: 'key value expiresAt previous next'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexCache-LRUCache'!
!classDefinition: 'NexLRUNode class' category: 'NexCache-LRUCache'!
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

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:57:50 pm (UTC)'!
cache
	"Answer the value of cache"

	^ cache! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:57:50 pm (UTC)'!
cache: anObject
	"Set the value of cache"

	cache := anObject! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:57:50 pm (UTC)'!
capacity
	"Answer the value of capacity"

	^ capacity! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:57:50 pm (UTC)'!
capacity: anObject
	"Set the value of capacity"

	capacity := anObject! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 25/Oct/2026, 6:36:10 am (UTC)'!
list
	"Answer the value of list"

	^ list! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 25/Oct/2026, 6:36:10 am (UTC)'!
list: anObject
	"Set the value of list"

	list := anObject! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:57:50 pm (UTC)'!
mutex
	"Answer the value of mutex"

	^ mutex! !

!NexLRUCache methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 7:57:50 pm (UTC)'!
mutex: anObject
	"Set the value of mutex"

	mutex := anObject! !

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

!NexLRUCache methodsFor: 'as yet unclassified' stamp: 'schorsch 25/Oct/2026, 4:37:06 pm (UTC)'!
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

!NexLRUCache methodsFor: 'as yet unclassified' stamp: 'schorsch 24/Oct/2026, 8:02:46 pm (UTC)'!
at: aKey ifAbsentPut: aBlock
	| val |
	
	(self at: aKey) ifNotNil: [ :cachedVal | ^ cachedVal ].
	
	"Loader ausführen (außerhalb des Mutex, um Locks kurz zu halten)"
	val := aBlock value.
	val ifNotNil: [ self at: aKey put: val ].
	^ val! !

!NexLRUCache methodsFor: 'as yet unclassified' stamp: 'schorsch 25/Oct/2026, 3:14:22 pm (UTC)'!
at: aKey ifAbsentPut: aBlock fallback: fallbackValue

	^ [ self at: aKey ifAbsentPut: aBlock ]
		on: Error
		do: [ :ex | fallbackValue ]! !

!NexLRUCache methodsFor: 'as yet unclassified' stamp: 'schorsch 25/Oct/2026, 7:52:12 am (UTC)'!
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

!NexLRUCache methodsFor: 'as yet unclassified' stamp: 'schorsch 25/Oct/2026, 3:50:22 pm (UTC)'!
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

!NexLRUCache methodsFor: 'as yet unclassified' stamp: 'schorsch 25/Oct/2026, 3:49:27 pm (UTC)'!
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

!NexLRUList methodsFor: 'initialization' stamp: 'schorsch 25/Oct/2026, 6:23:51 am (UTC)'!
initialize

	super initialize.
	size := 0.
	
	"Dummy Sentinel-Nodes erstellen"
	head := NexLRUNode new.
	tail := NexLRUNode new.
	
	"Head und Tail miteinander verbinden"
	head next: tail.
	tail previous: head.! !

!NexLRUList methodsFor: 'moving' stamp: 'schorsch 25/Oct/2026, 6:25:33 am (UTC)'!
addFirst: aNode
	"Fügt einen Knoten direkt hinter dem Sentinel 'head' ein (Most Recently Used)"

	aNode next: head next.
	aNode previous: head.

	head next previous: aNode.
	head next: aNode.

	size := size + 1.

	^ aNode! !

!NexLRUList methodsFor: 'moving' stamp: 'schorsch 25/Oct/2026, 6:27:21 am (UTC)'!
moveToFront: aNode
	"Schiebt einen bestehenden Knoten an die Spitze (MRU)"
	
	self remove: aNode.
	self addFirst: aNode.! !

!NexLRUList methodsFor: 'moving' stamp: 'schorsch 25/Oct/2026, 6:26:58 am (UTC)'!
remove: aNode
	"Klinkt einen beliebigen bekannten Knoten aus der Liste aus"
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

!NexLRUList methodsFor: 'moving' stamp: 'schorsch 25/Oct/2026, 6:27:55 am (UTC)'!
removeLast
	"Entfernt das älteste Element direkt vor dem Sentinel 'tail' (Least Recently Used)"

	size = 0 ifTrue: [ ^ nil ].
	^ self remove: tail previous! !

!NexLRUList methodsFor: 'accessing' stamp: 'schorsch 25/Oct/2026, 6:23:19 am (UTC)'!
head
	"Answer the value of head"

	^ head! !

!NexLRUList methodsFor: 'accessing' stamp: 'schorsch 25/Oct/2026, 6:23:19 am (UTC)'!
head: anObject
	"Set the value of head"

	head := anObject! !

!NexLRUList methodsFor: 'accessing' stamp: 'schorsch 25/Oct/2026, 6:23:19 am (UTC)'!
size: anObject
	"Set the value of size"

	size := anObject! !

!NexLRUList methodsFor: 'accessing' stamp: 'schorsch 25/Oct/2026, 6:23:19 am (UTC)'!
tail
	"Answer the value of tail"

	^ tail! !

!NexLRUList methodsFor: 'accessing' stamp: 'schorsch 25/Oct/2026, 6:23:19 am (UTC)'!
tail: anObject
	"Set the value of tail"

	tail := anObject! !

!NexLRUNode methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 8:26:14 pm (UTC)'!
expiresAt
	"Answer the value of expiresAt"

	^ expiresAt! !

!NexLRUNode methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 8:26:14 pm (UTC)'!
expiresAt: anObject
	"Set the value of expiresAt"

	expiresAt := anObject! !

!NexLRUNode methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 8:26:14 pm (UTC)'!
key
	"Answer the value of key"

	^ key! !

!NexLRUNode methodsFor: 'accessing' stamp: 'schorsch 24/Oct/2026, 8:26:14 pm (UTC)'!
key: anObject
	"Set the value of key"

	key := anObject! !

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

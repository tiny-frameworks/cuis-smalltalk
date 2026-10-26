'From Cuis7.9 [latest update: #8266] on 26 October 2026 at 9:51:20 am'!
'Description '!
!provides: 'NexCacheTests' 1 1!
!requires: 'NexCache' 1 1 nil!
SystemOrganization addCategory: #NexCacheTests!
SystemOrganization addCategory: #'NexCacheTests-LRUCache'!


!classDefinition: #NexLRUCacheTest category: #'NexCacheTests-LRUCache'!
TestCase subclass: #NexLRUCacheTest
	instanceVariableNames: 'cache'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexCacheTests-LRUCache'!
!classDefinition: 'NexLRUCacheTest class' category: #'NexCacheTests-LRUCache'!
NexLRUCacheTest class
	instanceVariableNames: ''!


!NexLRUCacheTest methodsFor: 'tests' stamp: 'schorsch 26/Oct/2026, 8:12:36 am (UTC)'!
testBackgroundCleanup
	| shortCache |

	"create Cache with 100ms TTL"
	shortCache := NexLRUCache new initializeCapacity: 5 ttl: 100 milliSeconds.
	
	"Insert 2 entities"
	shortCache at: 'key1' put: 'val1'.
	shortCache at: 'key2' put: 'val2'.
	
	self assert: shortCache size equals: 2.
	
	[
		"Start background -cleanup, every 50ms "
		shortCache startCleanupEvery: 50 milliSeconds.
		
		"Wait until the TTL (100ms) has expired and the cleanup process has run at least 1–2 times."
		(Delay forMilliseconds: 180) wait.
		
		"Verify whether the background process has completely removed the expired items from the cache and the list."
		self assert: shortCache isEmpty.
		self assert: shortCache size equals: 0.
		self assert: (shortCache includesKey: 'key1') not.
	] ensure: [
		"Ensure the process is stopped after the test"
		shortCache stopCleanup ]
	! !

!NexLRUCacheTest methodsFor: 'tests' stamp: 'schorsch 25/Oct/2026, 2:57:34 pm (UTC)'!
testBasicPutAndGet
	
	cache at: 'a' put: 100.
		
	self assert: (cache at: 'a') equals: 100.
	self assert: (cache at: 'b') isNil.
	! !

!NexLRUCacheTest methodsFor: 'tests' stamp: 'schorsch 26/Oct/2026, 8:13:44 am (UTC)'!
testEvictionOrder
	
	cache at: 'a' put: 1.
	cache at: 'b' put: 2.
	cache at: 'c' put: 3.
	
	"Accessing 'a' moves it to the very front (MRU). 'b' is now the oldest (LRU)."
	cache at: 'a'.
	
	"'Add 'd' -> 'b' must be removed"
	cache at: 'd' put: 4.
	
	self assert: (cache at: 'a') equals: 1.
	self assert: (cache at: 'b') isNil. "b was discarded"
	self assert: (cache at: 'c') equals: 3.
	self assert: (cache at: 'd') equals: 4.
	! !

!NexLRUCacheTest methodsFor: 'tests' stamp: 'schorsch 26/Oct/2026, 8:14:27 am (UTC)'!
testExpiration
	| shortCache |
	
	shortCache := NexLRUCache new initializeCapacity: 2 ttl: 100 milliSeconds.
	shortCache at: 'temp' put: 'value'.
	
	self assert: (shortCache at: 'temp') equals: 'value'.
	
	"Wait until TTL has expired"
	(Delay forMilliseconds: 150) wait.
	
	self assert: (shortCache at: 'temp') isNil.! !

!NexLRUCacheTest methodsFor: 'tests' stamp: 'schorsch 25/Oct/2026, 3:15:22 pm (UTC)'!
testIncludesKey

	cache at: 'a' put: 1.
	self assert: (cache includesKey: 'a').
	self deny: (cache includesKey: 'b').
! !

!NexLRUCacheTest methodsFor: 'tests' stamp: 'schorsch 26/Oct/2026, 8:15:17 am (UTC)'!
testLoaderPattern
	| executed |
	
	executed := false.
	
	"First call: Loader must runn"
	cache at: 'key1' ifAbsentPut: [ executed := true. 'computedValue' ].
	self assert: executed.
	self assert: (cache at: 'key1') equals: 'computedValue'.
	
	"Second call: Value comes from cache; loader must NOT run again"
	executed := false.
	cache at: 'key1' ifAbsentPut: [ executed := true. 'newValue' ].
	self deny: executed.! !

!NexLRUCacheTest methodsFor: 'tests' stamp: 'schorsch 25/Oct/2026, 3:16:42 pm (UTC)'!
testRemoveAll

	cache at: 'a' put: 1.
	cache at: 'b' put: 2.

	cache removeAll.

	self assert: cache isEmpty.
	self assert: (cache at: 'a') isNil.! !

!NexLRUCacheTest methodsFor: 'tests' stamp: 'schorsch 25/Oct/2026, 3:15:05 pm (UTC)'!
testRemoveKey

	cache at: 'a' put: 100.
	self assert: (cache removeKey: 'a') equals: 100.
	self assert: (cache at: 'a') isNil.
	self assert: cache isEmpty.
! !

!NexLRUCacheTest methodsFor: 'setUp/tearDown' stamp: 'schorsch 26/Oct/2026, 8:15:51 am (UTC)'!
setUp

	super setUp.
	
	"Cache with capacity 3 and 10 seconds TTL"
	cache := NexLRUCache new initializeCapacity: 3 ttl: 10 seconds.! !

!NexLRUCacheTest methodsFor: 'accessing' stamp: 'schorsch 25/Oct/2026, 7:05:56 am (UTC)'!
cache
	"Answer the value of cache"

	^ cache! !

!NexLRUCacheTest methodsFor: 'accessing' stamp: 'schorsch 26/Oct/2026, 8:16:13 am (UTC)'!
cache: aCacheObject
	"Set the value of cache"

	cache := aCacheObject! !

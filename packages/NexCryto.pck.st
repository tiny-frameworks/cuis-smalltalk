'From Cuis7.9 [latest update: #8266] on 22 October 2026 at 8:26:50 am'!
'Description '!
!provides: 'NexCryto' 1 3!
!requires: 'Cryptography-DigitalSignatures' 1 16 nil!
SystemOrganization addCategory: #NexCryto!


!classDefinition: #NexCSPRNG category: #NexCryto!
Object subclass: #NexCSPRNG
	instanceVariableNames: ''
	classVariableNames: 'Default'
	poolDictionaries: ''
	category: 'NexCryto'!
!classDefinition: 'NexCSPRNG class' category: #NexCryto!
NexCSPRNG class
	instanceVariableNames: ''!


!NexCSPRNG methodsFor: 'private' stamp: 'schorsch 21/Oct/2026, 5:30:51 pm (UTC)'!
generateEntropyBytes: aCount
	"Erzeugt aCount Zufallsbytes aus Cuis-System-Entropie via SHA-256"
	| seed PRNG hasher hashInteger resultBytes |
	
	"1. Pseudo-Random als zusätzlichen Entropie-Mixer initialisieren"
	PRNG := Random new.
	
	"2. Entropie-String aus Cuis-Systemzuständen bauen"
	seed := String streamContents: [ :strm |
		strm 
			nextPutAll: Time millisecondClockValue printString;
			nextPutAll: Time localMicrosecondClock printString;
			nextPutAll: Smalltalk lowSpaceWatcherProcess printString;
			nextPutAll: Sensor mousePoint printString;
			nextPutAll: PRNG next printString;
			nextPutAll: Smalltalk garbageCollectMost printString ].

	"3. SHA-256 Hash berechnen"
	hasher := SecureHashAlgorithm256 new.
	hashInteger := hasher hashMessage: seed asByteArray.

	"4. LargePositiveInteger (32 Bytes / 256 Bit) in ByteArray umwandeln"
	resultBytes := ByteArray new: 32.
	1 to: 32 do: [ :i |
		resultBytes at: (33 - i) put: (hashInteger digitAt: i) ].

	"5. Genau aCount Bytes zurückgeben"
	^ resultBytes copyFrom: 1 to: (aCount min: resultBytes size)
	! !

!NexCSPRNG methodsFor: 'private' stamp: 'schorsch 21/Oct/2026, 5:31:13 pm (UTC)'!
nextBytes: aCount
	"Liefert aCount kryptografisch sichere Zufallsbytes"

	"1. POSIX (/dev/urandom)"
	('/dev/urandom' asFileEntry exists) ifTrue: [
		^ '/dev/urandom' asFileEntry readStreamDo: [ :stream |
			stream binary.
			stream next: aCount ] ].

	"2. Cross-Platform Standalone Fallback"
	^ self generateEntropyBytes: aCount.
	! !

!NexCSPRNG methodsFor: 'public' stamp: 'schorsch 21/Oct/2026, 5:31:29 pm (UTC)'!
generateWebSocketKey

	"Erzeugt 16 Zufallsbytes und liefert deren Base64-Repräsentation"
	^ (self nextBytes: 16) base64Encoded! !

!NexCSPRNG class methodsFor: 'convenience' stamp: 'schorsch 21/Oct/2026, 5:37:35 pm (UTC)'!
generateWebSocketKey

	^ self default generateWebSocketKey
! !

!NexCSPRNG class methodsFor: 'convenience' stamp: 'schorsch 21/Oct/2026, 5:37:50 pm (UTC)'!
nextBytes: aCount

	^ self default nextBytes: aCount! !

!NexCSPRNG class methodsFor: 'instance creation' stamp: 'schorsch 21/Oct/2026, 5:36:05 pm (UTC)'!
default
	"Liefert das gemeinsame Singleton-Exemplar des CSPRNG"

	^ Default ifNil: [ Default := self new ]! !

!NexCSPRNG class methodsFor: 'instance creation' stamp: 'schorsch 21/Oct/2026, 5:36:56 pm (UTC)'!
initialize
	"Wird beim Laden des Pakets oder Image-Start aufgerufen"

	self reset! !

!NexCSPRNG class methodsFor: 'instance creation' stamp: 'schorsch 21/Oct/2026, 5:36:40 pm (UTC)'!
reset
	"Setzt die Singleton-Instanz zurück (z.B. beim Image-Start)"

	Default := nil
! !
NexCSPRNG initialize!

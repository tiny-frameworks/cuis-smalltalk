'From Cuis7.9 [latest update: #8266] on 21 October 2026 at 4:55:19 pm'!
'Description '!
!provides: 'NexP2PTests' 1 8!
!requires: 'Cuis-Base' 79 8266 nil!
!requires: 'NexP2P' 1 3 nil!
SystemOrganization addCategory: #NexP2PTests!
SystemOrganization addCategory: #'NexP2PTests-Protocol'!
SystemOrganization addCategory: #'NexP2PTests-Dispatcher'!
SystemOrganization addCategory: #'NexP2PTests-Delegate'!
SystemOrganization addCategory: #'NexP2PTests-Node'!


!classDefinition: #NexP2PTestDelegate category: #'NexP2PTests-Delegate'!
Object subclass: #NexP2PTestDelegate
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2PTests-Delegate'!
!classDefinition: 'NexP2PTestDelegate class' category: #'NexP2PTests-Delegate'!
NexP2PTestDelegate class
	instanceVariableNames: ''!

!classDefinition: #NexP2PDispatcherTest category: #'NexP2PTests-Dispatcher'!
TestCase subclass: #NexP2PDispatcherTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2PTests-Dispatcher'!
!classDefinition: 'NexP2PDispatcherTest class' category: #'NexP2PTests-Dispatcher'!
NexP2PDispatcherTest class
	instanceVariableNames: ''!

!classDefinition: #NexP2PNodeTest category: #'NexP2PTests-Node'!
TestCase subclass: #NexP2PNodeTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2PTests-Node'!
!classDefinition: 'NexP2PNodeTest class' category: #'NexP2PTests-Node'!
NexP2PNodeTest class
	instanceVariableNames: ''!

!classDefinition: #NexP2PProtocolTest category: #'NexP2PTests-Protocol'!
TestCase subclass: #NexP2PProtocolTest
	instanceVariableNames: 'protocol message'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'NexP2PTests-Protocol'!
!classDefinition: 'NexP2PProtocolTest class' category: #'NexP2PTests-Protocol'!
NexP2PProtocolTest class
	instanceVariableNames: ''!


!NexP2PTestDelegate methodsFor: 'testing' stamp: 'sch 19/Oct/2026, 4:39:53 pm (UTC)'!
handlesMethod: aString

	^ aString = 'system.ping'
	! !

!NexP2PTestDelegate methodsFor: 'testing' stamp: 'sch 19/Oct/2026, 4:40:10 pm (UTC)'!
ping

	self error: 'Test error'! !

!NexP2PDispatcherTest methodsFor: 'testing' stamp: 'sch 19/Oct/2026, 4:26:11 pm (UTC)'!
testDelegateError
	| dispatcher protocol request response errorObject |

	dispatcher := NexP2PDispatcher new.
	dispatcher delegate: NexP2PTestDelegate new.
	protocol := NexP2PProtocol new.

	request := protocol
		requestWithMethod: 'system.ping'
		params: nil
		id: 9.

	response := dispatcher dispatchRequest: request.
	errorObject := response at: 'error'.

	self assert: (errorObject at: 'code') = NexP2PConstants internalError.
	self assert: (response at: 'id') = 9.
	self deny: (response includesKey: 'result')
	! !

!NexP2PDispatcherTest methodsFor: 'testing' stamp: 'sch 19/Oct/2026, 4:34:54 pm (UTC)'!
testDelegateErrorNotification
	| dispatcher protocol request response |

	dispatcher := NexP2PDispatcher new.
	dispatcher delegate: NexP2PTestDelegate new.
	protocol := NexP2PProtocol new.

	request := protocol
		requestWithMethod: 'system.ping'
		params: nil
		id: nil.

	response := dispatcher dispatchRequest: request.

	self assert: response isNil
	! !

!NexP2PDispatcherTest methodsFor: 'testing' stamp: 'sch 19/Oct/2026, 4:21:12 pm (UTC)'!
testEcho
	| dispatcher protocol params request response |

	dispatcher := NexP2PDispatcher new.
	protocol := NexP2PProtocol new.

	params := Dictionary new.
	params at: 'text' put: 'Hallo'.

	request := protocol
		requestWithMethod: 'system.echo'
		params: params
	id: 7.

	response := dispatcher dispatchRequest: request.

	self assert: (response at: 'id') = 7.
	self assert: ((response at: 'result') at: 'text') = 'Hallo'.
	self deny: (response includesKey: 'error')
	! !

!NexP2PDispatcherTest methodsFor: 'testing' stamp: 'sch 19/Oct/2026, 4:24:30 pm (UTC)'!
testInvalidRequest
	| dispatcher request response errorObject |

	dispatcher := NexP2PDispatcher new.

	request := Dictionary new.
	request at: 'method' put: 'system.ping'.
	request at: 'id' put: 10.

	response := dispatcher dispatchRequest: request.
	errorObject := response at: 'error'.

	self assert: (errorObject at: 'code') = NexP2PConstants invalidRequest.
	self assert: (response at: 'id') = nil.
	self deny: (response includesKey: 'result')
	! !

!NexP2PDispatcherTest methodsFor: 'testing' stamp: 'sch 19/Oct/2026, 4:23:22 pm (UTC)'!
testMethodNotFound
	| dispatcher protocol request response errorObject |

	dispatcher := NexP2PDispatcher new.
	protocol := NexP2PProtocol new.

	request := protocol
	requestWithMethod: 'system.unknown'
		params: nil
		id: 8.

	response := dispatcher dispatchRequest: request.
	errorObject := response at: 'error'.

	self assert: (errorObject at: 'code') = NexP2PConstants methodNotFound.
	self assert: (response at: 'id') = 8.
	self deny: (response includesKey: 'result')
	! !

!NexP2PDispatcherTest methodsFor: 'testing' stamp: 'sch 19/Oct/2026, 4:31:11 pm (UTC)'!
testPingNotification
	| dispatcher protocol request response |

	dispatcher := NexP2PDispatcher new.
	protocol := NexP2PProtocol new.

	request := protocol
		requestWithMethod: 'system.ping'
		params: nil
		id: nil.

	response := dispatcher dispatchRequest: request.

	self assert: response isNil
	! !

!NexP2PDispatcherTest methodsFor: 'testing' stamp: 'sch 19/Oct/2026, 4:31:56 pm (UTC)'!
testUnknownMethodNotification
	| dispatcher protocol request response |

	dispatcher := NexP2PDispatcher new.
	protocol := NexP2PProtocol new.

	request := protocol
		requestWithMethod: 'system.unknown'
		params: nil
		id: nil.

	response := dispatcher dispatchRequest: request.

	self assert: response isNil
	! !

!NexP2PNodeTest methodsFor: 'delegate' stamp: 'schorsch 20/Oct/2026, 12:09:08 pm (UTC)'!
testDefaultDelegate
	| node |

	node := NexP2PNode new.

	self assert: (node delegate isKindOf: NexP2PBaseDelegate)! !

!NexP2PNodeTest methodsFor: 'delegate' stamp: 'schorsch 20/Oct/2026, 12:10:01 pm (UTC)'!
testDispatcherUsesNodeDelegate
	| node |

	node := NexP2PNode new.

	self assert: node dispatcher delegate == node delegate! !

!NexP2PNodeTest methodsFor: 'delegate' stamp: 'schorsch 20/Oct/2026, 12:10:30 pm (UTC)'!
testReplacingDelegateUpdatesDispatcher
	| node newDelegate |

	node := NexP2PNode new.
	newDelegate := NexP2PBaseDelegate new.

	node delegate: newDelegate.

	self assert: node delegate == newDelegate.
	self assert: node dispatcher delegate == newDelegate! !

!NexP2PNodeTest methodsFor: 'testing' stamp: 'schorsch 20/Oct/2026, 12:22:10 pm (UTC)'!
testInitialState
	| node |

	node := NexP2PNode new.

	self assert: node state = #stopped.! !

!NexP2PNodeTest methodsFor: 'testing' stamp: 'schorsch 20/Oct/2026, 1:59:12 pm (UTC)'!
testNodeCanRestart
	| node |

	node := NexP2PNode new.
	node start.
	node stop.
	node start.

	self assert: node state = #running.
	self assert: node server notNil.

	node stop.
	
! !

!NexP2PNodeTest methodsFor: 'testing' stamp: 'schorsch 20/Oct/2026, 12:25:03 pm (UTC)'!
testStart
	| node |

	node := NexP2PNode new.
	node start.

	self assert: node state = #running.! !

!NexP2PNodeTest methodsFor: 'testing' stamp: 'schorsch 20/Oct/2026, 1:57:09 pm (UTC)'!
testStartCreatesServer
	| node |

	node := NexP2PNode new.
	node start.

	self assert: node state = #running.
	self assert: node server notNil.

	node stop.
	! !

!NexP2PNodeTest methodsFor: 'testing' stamp: 'schorsch 20/Oct/2026, 2:00:17 pm (UTC)'!
testStartDoesNotCreateSecondServer
	| node originalServer |

	node := NexP2PNode new.
	node start.
	originalServer := node server.

	node start.

	self assert: node state = #running.
	self assert: node server == originalServer.

	node stop.! !

!NexP2PNodeTest methodsFor: 'testing' stamp: 'schorsch 20/Oct/2026, 12:26:34 pm (UTC)'!
testStartIsIdempotent
	| node |

	node := NexP2PNode new.
	node start.
	node start.

	self assert: node state = #running.! !

!NexP2PNodeTest methodsFor: 'testing' stamp: 'schorsch 20/Oct/2026, 12:25:53 pm (UTC)'!
testStop
	| node |

	node := NexP2PNode new.
	node start.
	node stop.

	self assert: node state = #stopped! !

!NexP2PNodeTest methodsFor: 'testing' stamp: 'schorsch 20/Oct/2026, 1:58:09 pm (UTC)'!
testStopDestroysServer
	| node |

	node := NexP2PNode new.
	node start.
	node stop.

	self assert: node state = #stopped.
	self assert: node server isNil.
	! !

!NexP2PNodeTest methodsFor: 'testing' stamp: 'schorsch 20/Oct/2026, 12:27:04 pm (UTC)'!
testStopIsIdempotent
	| node |

	node := NexP2PNode new.
	node stop.

	self assert: node state = #stopped.! !

!NexP2PProtocolTest methodsFor: 'testing' stamp: 'sch 19/Oct/2026, 2:29:55 pm (UTC)'!
testDecode
	| validMessage validNotification invalidMessage invalidNotification|
	
	validMessage := '{"jsonrpc":"2.0","method":"system.ping","id":1}'.
	validNotification := '{"jsonrpc":"2.0","method":"system.ping"}'.
	
	invalidMessage := '{"jsonrpc":"1.0","method":"system.ping","id":1}'.
	invalidNotification :=  '{"jsonrpc":"2.0","method":"system.ping","id":1}'.
	
	message := protocol decode: validMessage.
	self assert: [ protocol isValidRequest: message ].
	
	message := protocol decode: validNotification.
	self assert: [ protocol isNotification: message ].
	
	message := protocol decode: invalidMessage.
	self assert: [ (protocol isValidRequest: message) not ] .
	
	message := protocol decode: invalidNotification.
	self assert: [ (protocol isNotification: message) not ].
	! !

!NexP2PProtocolTest methodsFor: 'setUp/tearDown' stamp: 'sch 19/Oct/2026, 2:17:14 pm (UTC)'!
setUp

	protocol := NexP2PProtocol new.! !

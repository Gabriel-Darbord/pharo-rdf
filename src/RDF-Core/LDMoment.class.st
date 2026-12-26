"
I am the value of a date or a time of XML Schema. My second can be a fraction. My offset is the time zone in minutes, or nil when the text has none.

	(LDLiteral lexical: '2026-12-25T10:00:00Z' datatype: LDXsd dateTime) value

DateAndTime of Pharo always has a time zone, and its years have a limit. XML Schema says that a moment without a time zone can be anywhere within 14 hours of the same moment in UTC. So #isBefore: answers nil when it cannot know.
"
Class {
	#name : 'LDMoment',
	#superclass : 'Object',
	#instVars : [
		'year',
		'month',
		'day',
		'hour',
		'minute',
		'second',
		'offset'
	],
	#category : 'RDF-Core-Datatypes',
	#package : 'RDF-Core',
	#tag : 'Datatypes'
}

{ #category : 'calendar' }
LDMoment class >> daysInMonth: aMonth year: aYear [

	aMonth = 2 ifFalse: [ ^ #( 31 28 31 30 31 30 31 31 30 31 30 31 ) at: aMonth ].
	^ (aYear \\ 4 = 0 and: [ aYear \\ 100 ~= 0 or: [ aYear \\ 400 = 0 ] ])
		  ifTrue: [ 29 ]
		  ifFalse: [ 28 ]
]

{ #category : 'calendar' }
LDMoment class >> daysSinceEpochOfYear: aYear month: aMonth day: aDay [
	"In the calendar of today, before and after its beginning. The year is counted from March, so that the leap day is the last one."

	| year era yearOfEra dayOfYear |
	year := aMonth <= 2
		        ifTrue: [ aYear - 1 ]
		        ifFalse: [ aYear ].
	era := year // 400.
	yearOfEra := year \\ 400.
	dayOfYear := 153 * (aMonth + 9 \\ 12) + 2 // 5 + aDay - 1.
	^ era * 146097 + (yearOfEra * 365) + (yearOfEra // 4) - (yearOfEra // 100) + dayOfYear - 719468
]

{ #category : 'instance creation' }
LDMoment class >> fromDateAndTime: aDateAndTime [

	^ self new
		  year: aDateAndTime year;
		  month: aDateAndTime month;
		  day: aDateAndTime dayOfMonth;
		  hour: aDateAndTime hour;
		  minute: aDateAndTime minute;
		  second: aDateAndTime second + (aDateAndTime nanoSecond / 1000000000);
		  offset: aDateAndTime offset asSeconds // 60;
		  yourself
]

{ #category : 'calendar' }
LDMoment class >> largestOffset [
	"14 hours, in seconds."

	^ 50400
]

{ #category : 'converting' }
LDMoment >> asDate [
	"Without a time zone, it is the date that Pharo makes for these numbers."

	^ offset ifNil: [ Date year: year month: month day: day ] ifNotNil: [ self asDateAndTime asDate ]
]

{ #category : 'converting' }
LDMoment >> asDateAndTime [

	^ (DateAndTime
		   year: year
		   month: month
		   day: day
		   hour: 0
		   minute: 0
		   second: 0
		   nanoSecond: 0
		   offset: (offset ifNil: [ 0 ]) minutes)
	  + (Duration seconds: hour * 3600 + (minute * 60) + second truncated nanoSeconds: (second fractionPart * 1000000000) truncated)
]

{ #category : 'accessing' }
LDMoment >> day [

	^ day
]

{ #category : 'accessing' }
LDMoment >> day: anInteger [

	day := anInteger
]

{ #category : 'calendar' }
LDMoment >> goToNextDay [

	day := day + 1.
	day > (self class daysInMonth: month year: year) ifFalse: [ ^ self ].
	day := 1.
	month := month + 1.
	month > 12 ifFalse: [ ^ self ].
	month := 1.
	year := year + 1
]

{ #category : 'accessing' }
LDMoment >> hour [

	^ hour
]

{ #category : 'accessing' }
LDMoment >> hour: anInteger [

	hour := anInteger
]

{ #category : 'initialization' }
LDMoment >> initialize [
	"What a text does not say is as XML Schema fills it for comparing."

	super initialize.
	year := 1972.
	month := 12.
	day := 31.
	hour := minute := second := 0
]

{ #category : 'comparing' }
LDMoment >> isBefore: aMoment [
	"Answer true or false, or nil, as #isEqualTo:."

	| difference |
	difference := self secondsSinceEpoch - aMoment secondsSinceEpoch.
	offset isNil = aMoment offset isNil ifTrue: [ ^ difference < 0 ].
	^ difference abs > self class largestOffset
		  ifTrue: [ difference < 0 ]
		  ifFalse: [ nil ]
]

{ #category : 'comparing' }
LDMoment >> isEqualTo: aMoment [
	"Answer true or false, or nil when only one of us has a time zone and the difference is small."

	| difference |
	difference := self secondsSinceEpoch - aMoment secondsSinceEpoch.
	offset isNil = aMoment offset isNil ifTrue: [ ^ difference = 0 ].
	^ difference abs > self class largestOffset
		  ifTrue: [ false ]
		  ifFalse: [ nil ]
]

{ #category : 'testing' }
LDMoment >> isValid [
	"Hour 24 is allowed at the end of a day only."

	(month between: 1 and: 12) ifFalse: [ ^ false ].
	(day between: 1 and: (self class daysInMonth: month year: year)) ifFalse: [ ^ false ].
	(minute between: 0 and: 59) ifFalse: [ ^ false ].
	(second >= 0 and: [ second < 60 ]) ifFalse: [ ^ false ].
	^ hour < 24 or: [ hour = 24 and: [ minute = 0 and: [ second = 0 ] ] ]
]

{ #category : 'accessing' }
LDMoment >> minute [

	^ minute
]

{ #category : 'accessing' }
LDMoment >> minute: anInteger [

	minute := anInteger
]

{ #category : 'accessing' }
LDMoment >> month [

	^ month
]

{ #category : 'accessing' }
LDMoment >> month: anInteger [

	month := anInteger
]

{ #category : 'accessing' }
LDMoment >> offset [
	"The time zone in minutes, or nil."

	^ offset
]

{ #category : 'accessing' }
LDMoment >> offset: anInteger [

	offset := anInteger
]

{ #category : 'printing' }
LDMoment >> printOn: aStream [

	aStream nextPutAll: ((LDDatatype at: LDXsd dateTime) lexicalOf: self)
]

{ #category : 'accessing' }
LDMoment >> second [
	"An integer or a fraction."

	^ second
]

{ #category : 'accessing' }
LDMoment >> second: aNumber [

	second := aNumber
]

{ #category : 'converting' }
LDMoment >> secondsSinceEpoch [
	"The seconds since 1970 in UTC, as if a moment without a time zone was in UTC."

	^ (self class daysSinceEpochOfYear: year month: month day: day) * 86400 + (hour * 3600) + (minute * 60) + second
	  - ((offset ifNil: [ 0 ]) * 60)
]

{ #category : 'accessing' }
LDMoment >> year [

	^ year
]

{ #category : 'accessing' }
LDMoment >> year: anInteger [

	year := anInteger
]

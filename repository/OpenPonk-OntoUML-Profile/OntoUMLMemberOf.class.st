"
I represent the OntoUML `«memberOf»` stereotype applied to a UML Association. I model a meronymic (part-whole) relation where a member is part of a collective. I track whether the relation is essential or inseparable.
"
Class {
	#name : 'OntoUMLMemberOf',
	#superclass : 'OntoUMLElement',
	#category : 'OpenPonk-OntoUML-Profile-Model',
	#package : 'OpenPonk-OntoUML-Profile',
	#tag : 'Model'
}

{ #category : 'accessing - Meronymic' }
OntoUMLMemberOf >> base_Association [
	^ (sharedGeneralizations at: #Meronymic) base_Association
]

{ #category : 'accessing - Meronymic' }
OntoUMLMemberOf >> base_Association: anAssociation [
	(sharedGeneralizations at: #Meronymic) base_Association: anAssociation
]

{ #category : 'initialization' }
OntoUMLMemberOf >> configureCreatedElement: anAssociation [

	self configureMeronymicAssociation: anAssociation aggregation: OPUMLAggregationKind shared
]

{ #category : 'accessing - Meronymic' }
OntoUMLMemberOf >> essential [
	^ (sharedGeneralizations at: #Meronymic) essential
]

{ #category : 'accessing - Meronymic' }
OntoUMLMemberOf >> essential: aBoolean [
	(sharedGeneralizations at: #Meronymic) essential: aBoolean
]

{ #category : 'accessing - Meronymic' }
OntoUMLMemberOf >> immutablePart [
	^ (sharedGeneralizations at: #Meronymic) immutablePart
]

{ #category : 'accessing - Meronymic' }
OntoUMLMemberOf >> immutablePart: aBoolean [
	(sharedGeneralizations at: #Meronymic) immutablePart: aBoolean
]

{ #category : 'accessing - Meronymic' }
OntoUMLMemberOf >> immutableWhole [
	^ (sharedGeneralizations at: #Meronymic) immutableWhole
]

{ #category : 'accessing - Meronymic' }
OntoUMLMemberOf >> immutableWhole: aBoolean [
	(sharedGeneralizations at: #Meronymic) immutableWhole: aBoolean
]

{ #category : 'initialization' }
OntoUMLMemberOf >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #Meronymic.
	}
]

{ #category : 'initialization' }
OntoUMLMemberOf >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Meronymic put: (OntoUMLMeronymic newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #MemberOf put: self.
]

{ #category : 'accessing - Meronymic' }
OntoUMLMemberOf >> inseparable [
	^ (sharedGeneralizations at: #Meronymic) inseparable
]

{ #category : 'accessing - Meronymic' }
OntoUMLMemberOf >> inseparable: aBoolean [
	(sharedGeneralizations at: #Meronymic) inseparable: aBoolean
]

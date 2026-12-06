"
I represent the OntoUML `«subCollectionOf»` stereotype applied to a UML Association. I model a meronymic (part-whole) relation between collections, tracking essential and inseparable constraints.
"
Class {
	#name : 'OntoUMLSubCollectionOf',
	#superclass : 'OntoUMLElement',
	#category : 'OpenPonk-OntoUML-Profile-Model',
	#package : 'OpenPonk-OntoUML-Profile',
	#tag : 'Model'
}

{ #category : 'accessing - Meronymic' }
OntoUMLSubCollectionOf >> base_Association [
	^ (sharedGeneralizations at: #Meronymic) base_Association
]

{ #category : 'accessing - Meronymic' }
OntoUMLSubCollectionOf >> base_Association: anAssociation [
	(sharedGeneralizations at: #Meronymic) base_Association: anAssociation
]

{ #category : 'initialization' }
OntoUMLSubCollectionOf >> configureCreatedElement: anAssociation [

	self configureMeronymicAssociation: anAssociation aggregation: OPUMLAggregationKind shared
]

{ #category : 'accessing - Meronymic' }
OntoUMLSubCollectionOf >> essential [
	^ (sharedGeneralizations at: #Meronymic) essential
]

{ #category : 'accessing - Meronymic' }
OntoUMLSubCollectionOf >> essential: aBoolean [
	(sharedGeneralizations at: #Meronymic) essential: aBoolean
]

{ #category : 'accessing - Meronymic' }
OntoUMLSubCollectionOf >> immutablePart [
	^ (sharedGeneralizations at: #Meronymic) immutablePart
]

{ #category : 'accessing - Meronymic' }
OntoUMLSubCollectionOf >> immutablePart: aBoolean [
	(sharedGeneralizations at: #Meronymic) immutablePart: aBoolean
]

{ #category : 'accessing - Meronymic' }
OntoUMLSubCollectionOf >> immutableWhole [
	^ (sharedGeneralizations at: #Meronymic) immutableWhole
]

{ #category : 'accessing - Meronymic' }
OntoUMLSubCollectionOf >> immutableWhole: aBoolean [
	(sharedGeneralizations at: #Meronymic) immutableWhole: aBoolean
]

{ #category : 'initialization' }
OntoUMLSubCollectionOf >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #Meronymic.
	}
]

{ #category : 'initialization' }
OntoUMLSubCollectionOf >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Meronymic put: (OntoUMLMeronymic newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #SubCollectionOf put: self.
]

{ #category : 'accessing - Meronymic' }
OntoUMLSubCollectionOf >> inseparable [
	^ (sharedGeneralizations at: #Meronymic) inseparable
]

{ #category : 'accessing - Meronymic' }
OntoUMLSubCollectionOf >> inseparable: aBoolean [
	(sharedGeneralizations at: #Meronymic) inseparable: aBoolean
]

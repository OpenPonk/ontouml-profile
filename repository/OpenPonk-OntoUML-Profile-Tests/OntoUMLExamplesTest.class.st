"
Verifies construction and profile application of bundled OntoUML example models.
"
Class {
	#name : 'OntoUMLExamplesTest',
	#superclass : 'TestCase',
	#category : 'OpenPonk-OntoUML-Profile-Tests-Examples',
	#package : 'OpenPonk-OntoUML-Profile-Tests',
	#tag : 'Examples'
}

{ #category : 'tests' }
OntoUMLExamplesTest >> testEmptyModelCreatesNamedPackageWithOntoUMLProfile [

	| model |
	model := OntoUMLExamples emptyModel.
	self assert: model class identicalTo: OPUMLPackage.
	self assert: model name equals: 'OntoUML Model'.
	self assertEmpty: model packagedElements.
	self assertCollection: (model profileApplications collect: [ :each | each appliedProfile name ]) hasSameElements: { 'OntoUML' }
]

{ #category : 'tests' }
OntoUMLExamplesTest >> testExampleBloodDonationUsesAllConcreteStereotypesProperly [

	| model expectedStereotypes appliedStereotypes derivationAssociation relatorClass materialAssociation |
	model := OntoUMLExamples exampleBloodDonation.
	expectedStereotypes := (OntoUMLProfileFactory profile ownedStereotype reject: #isAbstract thenCollect: #name) asSet.
	appliedStereotypes := (model packagedElements flatCollect: [ :eachElement |
		                       eachElement appliedStereotypes collect: #umlClassName ]) asSet.
	self assertCollection: appliedStereotypes hasSameElements: expectedStereotypes.

	relatorClass := model packagedElements detect: [ :each | each name = 'BloodDonation' ].
	materialAssociation := model packagedElements detect: [ :each | each name = 'donatesWith' ].
	derivationAssociation := model packagedElements detect: [ :each |
		                         each appliedStereotypes anySatisfy: [ :stereo | stereo class == OntoUMLDerivation ] ].
	self assert: derivationAssociation memberEnds first type identicalTo: relatorClass.
	self assert: derivationAssociation memberEnds second type identicalTo: materialAssociation.

	{
		('staffMember' -> OPUMLAggregationKind shared).
		('subStaff' -> OPUMLAggregationKind shared).
		('plasmaFraction' -> OPUMLAggregationKind composite).
		('kitBag' -> OPUMLAggregationKind composite) } do: [ :pair |
			| meronymicAssociation |
			meronymicAssociation := model packagedElements detect: [ :each | each name = pair key ].
			self assert: meronymicAssociation memberEnds first aggregation equals: OPUMLAggregationKind none.
			self assert: meronymicAssociation memberEnds second aggregation equals: pair value ].

	#( 'PhysicalEntity' 'InsuredEntity' 'ClinicalClient' 'EligibleEntity' ) do: [ :nonSortalName |
			| nonSortalClass |
			nonSortalClass := model packagedElements detect: [ :each | each name = nonSortalName ].
			self assert: nonSortalClass isAbstract description: nonSortalName , ' non-sortal must be abstract' ].

	#( 'Person' 'BloodDonation' 'WholeBlood' 'MedicalStaff' ) do: [ :concreteName |
			| concreteClass |
			concreteClass := model packagedElements detect: [ :each | each name = concreteName ].
			self deny: concreteClass isAbstract description: concreteName , ' sortal or moment must not be abstract' ]
]

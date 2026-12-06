"
I represent the OntoUML `«mixin»` stereotype applied to a UML Class. I model a semi-rigid non-sortal that classifies entities of multiple kinds, being essential to some instances and contingent to others.
"
Class {
	#name : 'OntoUMLMixin',
	#superclass : 'OntoUMLElement',
	#category : 'OpenPonk-OntoUML-Profile-Model',
	#package : 'OpenPonk-OntoUML-Profile',
	#tag : 'Model'
}

{ #category : 'accessing - Object' }
OntoUMLMixin >> base_Class [
	^ (sharedGeneralizations at: #Object) base_Class
]

{ #category : 'accessing - Object' }
OntoUMLMixin >> base_Class: aClass [
	(sharedGeneralizations at: #Object) base_Class: aClass
]

{ #category : 'initialization' }
OntoUMLMixin >> configureCreatedElement: aClass [

	aClass isAbstract: true
]

{ #category : 'initialization' }
OntoUMLMixin >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #SemiRigidMixin.
	}
]

{ #category : 'initialization' }
OntoUMLMixin >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Object put: (OntoUMLObject newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #MixinClass put: (OntoUMLMixinClass newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #NonRigidMixin put: (OntoUMLNonRigidMixin newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #SemiRigidMixin put: (OntoUMLSemiRigidMixin newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Mixin put: self.
]

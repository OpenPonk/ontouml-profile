"
Verifies OntoUML plugin metadata, prerequisite plugin declarations, system settings registration, and style editor launch.
"
Class {
	#name : 'OntoUMLPluginTest',
	#superclass : 'TestCase',
	#category : 'OpenPonk-OntoUML-Plugin-Tests-Plugin',
	#package : 'OpenPonk-OntoUML-Plugin-Tests',
	#tag : 'Plugin'
}

{ #category : 'tests' }
OntoUMLPluginTest >> testOntoUMLPaletteExposesAllConcreteStereotypesWithProperDefaults [

	| project model projectController diagram diagramController palette expectedStereotypes entryLabels nonSortalNames meronymicAggregations relatorClass kindClass materialAssociation |
	project := OPProject named: 'OntoUMLPaletteTest'.
	model := OntoUMLExamples emptyModel.
	relatorClass := OPUMLClass new
		                name: 'RelatorA';
		                applyStereotype: OntoUMLRelator new;
		                yourself.
	kindClass := OPUMLClass new
		             name: 'KindB';
		             applyStereotype: OntoUMLKind new;
		             yourself.
	materialAssociation := OPUMLAssociation new name: 'materialRel'.
	OPUMLProperty new
		owningAssociation: materialAssociation;
		type: relatorClass.
	OPUMLProperty new
		owningAssociation: materialAssociation;
		type: kindClass.
	materialAssociation memberEnds addAll: materialAssociation ownedEnds.
	materialAssociation applyStereotype: OntoUMLMaterial new.
	model packagedElements addAll: {
			relatorClass.
			kindClass.
			materialAssociation }.
	project addModel: model.

	projectController := OPProjectController forProject: project.
	diagram := OPOpenPonkDiagram forModelElement: model.
	diagramController := OPUmlPackageDiagramController new.
	diagramController
		projectController: projectController;
		model: model;
		diagramElement: diagram;
		canvasPresenter: OPHeadlessCanvasPresenter new;
		showAllElements.

	palette := OPPalette new.
	diagramController initializeProfilesPalette: palette.
	expectedStereotypes := OntoUMLProfileFactory profile ownedStereotype reject: #isAbstract thenCollect: #name.
	entryLabels := palette entries collect: #label.
	self assertCollection: entryLabels includesAll: expectedStereotypes.

	nonSortalNames := #( 'Category' 'Mixin' 'RoleMixin' 'PhaseMixin' ).
	#( 'Category' 'Collective' 'Kind' 'Mixin' 'Mode' 'Phase' 'PhaseMixin' 'Quality' 'Quantity' 'Relator' 'Role' 'RoleMixin'
	   'SubKind' ) do: [ :stereoName |
			| entry umlClass classController |
			entry := palette entries detect: [ :each | each label = stereoName ].
			umlClass := OPUMLClass new name: 'Temp'.
			classController := OPUmlClassController new
				                   diagramController: diagramController;
				                   model: umlClass;
				                   yourself.
			(entry tool instVarNamed: #onComplete) value: classController.
			self assertCollection: (umlClass appliedStereotypes collect: #umlClassName) hasSameElements: { stereoName }.
			(nonSortalNames includes: stereoName)
				ifTrue: [ self assert: umlClass isAbstract description: stereoName , ' created from palette must be abstract' ]
				ifFalse: [ self deny: umlClass isAbstract description: stereoName , ' created from palette must not be abstract' ] ].

	meronymicAggregations := {
		                         ('ComponentOf' -> OPUMLAggregationKind composite).
		                         ('SubQuantityOf' -> OPUMLAggregationKind composite).
		                         ('MemberOf' -> OPUMLAggregationKind shared).
		                         ('SubCollectionOf' -> OPUMLAggregationKind shared) } asDictionary.
	#( 'Characterization' 'ComponentOf' 'Containment' 'Derivation' 'DomainFormal' 'Material' 'Mediation' 'MemberOf' 'SubCollectionOf'
	   'SubQuantityOf' ) do: [ :stereoName |
			| entry association assocController expectedAggregation targetElement |
			entry := palette entries detect: [ :each | each label = stereoName ].
			targetElement := stereoName = 'Derivation'
				                 ifTrue: [ materialAssociation ]
				                 ifFalse: [ kindClass ].
			association := OPUMLAssociation new name: 'TempAssoc'.
			OPUMLProperty new
				owningAssociation: association;
				type: relatorClass.
			OPUMLProperty new
				owningAssociation: association;
				type: targetElement.
			association memberEnds addAll: association ownedEnds.
			assocController := OPUmlAssociationController new
				                   diagramController: diagramController;
				                   model: association;
				                   yourself.
			(entry tool instVarNamed: #onComplete) value: assocController.
			self assertCollection: (association appliedStereotypes collect: #umlClassName) hasSameElements: { stereoName }.
			expectedAggregation := meronymicAggregations at: stereoName ifAbsent: [ OPUMLAggregationKind none ].
			self assert: association memberEnds second aggregation equals: expectedAggregation ]
]

{ #category : 'tests' }
OntoUMLPluginTest >> testOpenNotationStyleEditorOpensAndClosesWindow [

	| testApplication windowsBefore window newWindows |
	testApplication := OPApplication new.
	windowsBefore := (self currentWorld submorphs select: [ :morph | morph isSystemWindow ]) asIdentitySet.
	window := nil.
	[
		OPApplication use: testApplication during: [
				window := OntoUMLPlugin openNotationStyleEditor.
				self assert: window isOpen description: 'Notation style editor window must be open'.
				self assert: window presenter application identicalTo: testApplication.
				newWindows := self currentWorld submorphs select: [ :morph |
					              morph isSystemWindow and: [ (windowsBefore includes: morph) not ] ].
				self assert: newWindows size equals: 1 ] ] ensure: [
			window ifNotNil: [ window close ].
			self currentWorld submorphs
				select: [ :morph | morph isSystemWindow and: [ (windowsBefore includes: morph) not ] ]
				thenDo: [ :eachWindow | eachWindow delete ] ]
]

{ #category : 'tests' }
OntoUMLPluginTest >> testPluginMetadata [

	| plugin |
	plugin := OntoUMLPlugin new.
	self assert: OntoUMLPlugin repositoryName equals: #'class-editor'.
	self assertCollection: OntoUMLPlugin requiredPluginClasses hasSameElements: { OPUmlClassEditorPlugin }.
	self assert: plugin name equals: 'OntoUML UFO-A'.
	self assert: plugin defaultModelName equals: 'OntoUML UFO-A'.
	self assert: plugin icon isForm description: 'Plugin icon must be a Form'.
	self assertCollection: OntoUMLPlugin defaultProfiles hasSameElements: { OntoUMLProfileFactory profile }
]

{ #category : 'tests' }
OntoUMLPluginTest >> testSettingsOnRegistersStyleEditorButton [

	| builder buttonNode |
	builder := SettingTreeBuilder new.
	OntoUMLPlugin settingsOn: builder.
	buttonNode := builder nodeList detect: [ :each | each name = #openNotationStyleEditor ].
	self assert: buttonNode parentName equals: #openponk.
	self assert: buttonNode item target identicalTo: OntoUMLPlugin.
	self assert: buttonNode item label equals: 'OntoUML Element Styles'
]

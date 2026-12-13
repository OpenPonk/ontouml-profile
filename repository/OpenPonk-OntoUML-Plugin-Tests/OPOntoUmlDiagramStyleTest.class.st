"
Verifies notation-specific default style resolution for OntoUML classes and stereotypes, ensuring ontological color semantics are respected while local style overrides remain functional.
"
Class {
	#name : 'OPOntoUmlDiagramStyleTest',
	#superclass : 'TestCase',
	#instVars : [
		'ontoModel',
		'diagram',
		'shape',
		'umlClass'
	],
	#category : 'OpenPonk-OntoUML-Plugin-Tests-Plugin',
	#package : 'OpenPonk-OntoUML-Plugin-Tests',
	#tag : 'Plugin'
}

{ #category : 'helpers' }
OPOntoUmlDiagramStyleTest >> assertDarkThemeAdaptationOf: aShape named: categoryName canonicalColor: canonicalColor in: darkTheme [

	^ OPDiagramTheme use: darkTheme during: [
			  | renderedDark contrast |
			  aShape updateRenderFromTheme.
			  renderedDark := aShape roassalShape color.
			  self assert: renderedDark equals: (darkTheme adaptFillColor: canonicalColor).
			  self assert: aShape fillColor equals: canonicalColor.
			  contrast := darkTheme contrastRatioBetween: darkTheme textColor and: renderedDark.
			  self assert: contrast >= 4.5 description: (String streamContents: [ :stream |
						   stream nextPutAll: 'OntoUML '.
						   stream nextPutAll: categoryName.
						   stream nextPutAll: ' dark fill must achieve WCAG >= 4.5 contrast against textColor' ]).
			  canonicalColor hslSaturation > 0.02
				  ifTrue: [ self assert: renderedDark hue closeTo: canonicalColor hue precision: 2.0 ]
				  ifFalse: [
						  self assert: renderedDark hslSaturation <= 0.02 description: (String streamContents: [ :stream |
									   stream nextPutAll: 'Achromatic OntoUML '.
									   stream nextPutAll: categoryName.
									   stream nextPutAll: ' must remain neutral in dark mode' ]) ].
			  renderedDark ]
]

{ #category : 'helpers' }
OPOntoUmlDiagramStyleTest >> classShapeNamed: aName withStereotype: aStereotype [

	| element |
	element := OPUMLClass new
		           name: aName;
		           applyStereotype: aStereotype;
		           yourself.
	^ OPUmlClassShape in: diagram forModelElement: element
]

{ #category : 'helpers' }
OPOntoUmlDiagramStyleTest >> nineStereotypeCategoryShapes [

	^ {
		  ('Kind' -> (self classShapeNamed: 'KindClass' withStereotype: OntoUMLKind new)).
		  ('Collective' -> (self classShapeNamed: 'CollectiveClass' withStereotype: OntoUMLCollective new)).
		  ('Role' -> (self classShapeNamed: 'RoleClass' withStereotype: OntoUMLRole new)).
		  ('Phase' -> (self classShapeNamed: 'PhaseClass' withStereotype: OntoUMLPhase new)).
		  ('Relator' -> (self classShapeNamed: 'RelatorClass' withStereotype: OntoUMLRelator new)).
		  ('Category' -> (self classShapeNamed: 'CategoryClass' withStereotype: OntoUMLCategory new)).
		  ('RoleMixin' -> (self classShapeNamed: 'RoleMixinClass' withStereotype: OntoUMLRoleMixin new)).
		  ('Datatype' -> (OPUmlClassShape in: diagram forModelElement: (OPUMLDataType new
				     name: 'ValueType';
				     yourself))).
		  ('Enumeration' -> (OPUmlEnumerationShape in: diagram forModelElement: (OPUMLEnumeration new
				     name: 'ColorEnum';
				     yourself))) }
]

{ #category : 'running' }
OPOntoUmlDiagramStyleTest >> setUp [
	super setUp.
	ontoModel := OntoUMLPlugin new newModel.
	diagram := OPOpenPonkDiagram forModelElement: ontoModel.
	umlClass := OPUMLClass new.
	umlClass applyStereotype: OntoUMLKind new.
	shape := OPUmlClassShape in: diagram forModelElement: umlClass
]

{ #category : 'running' }
OPOntoUmlDiagramStyleTest >> tearDown [
	shape := nil.
	umlClass := nil.
	diagram := nil.
	ontoModel := nil.
	super tearDown
]

{ #category : 'tests' }
OPOntoUmlDiagramStyleTest >> testAllNineStereotypeCategoriesAdaptInDarkThemeWithWcagContrastAndDistinctColors [

	| sheet canvas darkTheme darkBlueTheme darkHexStrings |
	sheet := OntoUMLPlugin new defaultStyleSheet.
	canvas := RSCanvas new.
	darkTheme := OPDiagramTheme forUITheme: PharoDarkTheme new.
	darkBlueTheme := OPDiagramTheme forUITheme: DarkBlueTheme new.

	darkHexStrings := self nineStereotypeCategoryShapes collect: [ :entry |
			                  | categoryName categoryShape canonicalColor renderedDark |
			                  categoryName := entry key.
			                  categoryShape := entry value.
			                  canonicalColor := (sheet ruleForType: categoryName) at: #fillColor.

			                  OPDiagramTheme use: OPDiagramTheme light during: [
					                  categoryShape renderIn: canvas.
					                  self assert: categoryShape fillColor equals: canonicalColor.
					                  self assert: categoryShape roassalShape color equals: canonicalColor ].

			                  renderedDark := self
				                                  assertDarkThemeAdaptationOf: categoryShape
				                                  named: categoryName
				                                  canonicalColor: canonicalColor
				                                  in: darkTheme.
			                  self
				                  assertDarkThemeAdaptationOf: categoryShape
				                  named: categoryName
				                  canonicalColor: canonicalColor
				                  in: darkBlueTheme.

			                  OPDiagramTheme use: OPDiagramTheme light during: [
					                  categoryShape updateRenderFromTheme.
					                  self assert: categoryShape roassalShape color equals: canonicalColor ].
			                  renderedDark asHexString ].

	self assert: darkHexStrings asSet size equals: 9
]

{ #category : 'tests' }
OPOntoUmlDiagramStyleTest >> testCollectiveClassHasDefaultMintFillColor [
	| collectiveClass collectiveShape |
	collectiveClass := OPUMLClass new.
	collectiveClass applyStereotype: OntoUMLCollective new.
	collectiveShape := OPUmlClassShape in: diagram forModelElement: collectiveClass.
	self assert: collectiveShape fillColor equals: (Color fromHexString: 'D6FCEB')
]

{ #category : 'tests' }
OPOntoUmlDiagramStyleTest >> testEnumerationHasDefaultSlateColor [
	| sheet |
	sheet := OntoUMLPlugin new defaultStyleSheet.
	self assert: ((sheet ruleForType: 'Enumeration') at: #fillColor) equals: (Color fromHexString: 'DCE5EC')
]

{ #category : 'tests' }
OPOntoUmlDiagramStyleTest >> testKindClassHasDefaultGreenFillColor [
	self assert: shape fillColor equals: Color paleGreen
]

{ #category : 'tests' }
OPOntoUmlDiagramStyleTest >> testLocalOverrideTakesPrecedenceOverDefaultTypeColor [
	shape fillColor: Color blue.
	self assert: shape fillColor equals: Color blue.
	shape removeLocalStylePropertyNamed: #fillColor.
	self assert: shape fillColor equals: Color paleGreen
]

{ #category : 'tests' }
OPOntoUmlDiagramStyleTest >> testPhaseClassHasDefaultOrangeFillColor [
	| phaseClass phaseShape |
	phaseClass := OPUMLClass new.
	phaseClass applyStereotype: OntoUMLPhase new.
	phaseShape := OPUmlClassShape in: diagram forModelElement: phaseClass.
	self assert: phaseShape fillColor equals: Color paleOrange
]

{ #category : 'tests' }
OPOntoUmlDiagramStyleTest >> testRelatorClassHasDefaultCyanFillColor [
	| relatorClass relatorShape |
	relatorClass := OPUMLClass new.
	relatorClass applyStereotype: OntoUMLRelator new.
	relatorShape := OPUmlClassShape in: diagram forModelElement: relatorClass.
	self assert: relatorShape fillColor equals: Color paleBlue
]

{ #category : 'tests' }
OPOntoUmlDiagramStyleTest >> testRoleClassHasDefaultYellowFillColor [
	| roleClass roleShape |
	roleClass := OPUMLClass new.
	roleClass applyStereotype: OntoUMLRole new.
	roleShape := OPUmlClassShape in: diagram forModelElement: roleClass.
	self assert: roleShape fillColor equals: Color paleYellow
]

{ #category : 'tests' }
OPOntoUmlDiagramStyleTest >> testRoleMixinClassHasDefaultRedFillColor [
	| roleMixinClass roleMixinShape |
	roleMixinClass := OPUMLClass new.
	roleMixinClass applyStereotype: OntoUMLRoleMixin new.
	roleMixinShape := OPUmlClassShape in: diagram forModelElement: roleMixinClass.
	self assert: roleMixinShape fillColor equals: Color paleRed
]

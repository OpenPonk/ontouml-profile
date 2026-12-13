"
Verifies that user-configured style overrides registered in notation style settings take precedence over built-in default notation styles.
"
Class {
	#name : 'OPOntoUmlUserStyleOverrideTest',
	#superclass : 'TestCase',
	#instVars : [
		'ontoPlugin',
		'ontoModel',
		'diagram',
		'umlClass',
		'shape'
	],
	#category : 'OpenPonk-OntoUML-Plugin-Tests-Plugin',
	#package : 'OpenPonk-OntoUML-Plugin-Tests',
	#tag : 'Plugin'
}

{ #category : 'running' }
OPOntoUmlUserStyleOverrideTest >> setUp [
	super setUp.
	OPNotationStyleRegistry resetDefault.
	ontoPlugin := OntoUMLPlugin new.
	OPNotationStyleRegistry default
		atPlugin: ontoPlugin
		type: 'Kind'
		set: #fillColor
		to: Color red.
	ontoModel := ontoPlugin newModel.
	diagram := OPOpenPonkDiagram forModelElement: ontoModel.
	umlClass := OPUMLClass new.
	umlClass applyStereotype: OntoUMLKind new.
	shape := OPUmlClassShape in: diagram forModelElement: umlClass
]

{ #category : 'running' }
OPOntoUmlUserStyleOverrideTest >> tearDown [
	OPNotationStyleRegistry resetDefault.
	shape := nil.
	umlClass := nil.
	diagram := nil.
	ontoModel := nil.
	ontoPlugin := nil.
	super tearDown
]

{ #category : 'tests' }
OPOntoUmlUserStyleOverrideTest >> testUserOverrideRemainsCanonicalAndAdaptsOnDarkCanvas [

	| canvas darkTheme |
	canvas := RSCanvas new.
	darkTheme := OPDiagramTheme dark.
	OPDiagramTheme use: OPDiagramTheme light during: [
			shape renderIn: canvas.
			self assert: shape fillColor equals: Color red.
			self assert: shape roassalShape color equals: Color red ].

	OPDiagramTheme use: darkTheme during: [
			shape updateRenderFromTheme.
			self assert: shape fillColor equals: Color red.
			self assert: shape roassalShape color equals: (darkTheme adaptFillColor: Color red).
			self deny: shape roassalShape color equals: Color red ].

	OPDiagramTheme use: OPDiagramTheme light during: [
			shape updateRenderFromTheme.
			self assert: shape roassalShape color equals: Color red ]
]

{ #category : 'tests' }
OPOntoUmlUserStyleOverrideTest >> testUserOverrideTakesPrecedenceOverBuiltInDefault [
	"User override (Color red) must override NEMO default pastel green for Kind"
	self assert: shape fillColor equals: Color red
]

"
Verifies theme-aware caching, dark-mode color adaptation, and icon provider lookup for OntoUML plugin icons.
"
Class {
	#name : 'OntoUMLIconsTest',
	#superclass : 'TestCase',
	#category : 'OpenPonk-OntoUML-Plugin-Tests-Icons',
	#package : 'OpenPonk-OntoUML-Plugin-Tests',
	#tag : 'Icons'
}

{ #category : 'helpers' }
OntoUMLIconsTest >> alphaValuesOf: aForm [

	| form32 width height values |
	form32 := aForm asFormOfDepth: 32.
	form32 unhibernate.
	width := form32 width.
	height := form32 height.
	values := ByteArray new: width * height.
	1 to: values size do: [ :index | values at: index put: ((form32 bits at: index) bitShift: -24) ].
	^ values
]

{ #category : 'helpers' }
OntoUMLIconsTest >> averageOpaqueLuminanceOf: aForm [

	| form32 bits opaqueCount luminanceSum |
	form32 := aForm asFormOfDepth: 32.
	form32 unhibernate.
	bits := form32 bits.
	opaqueCount := 0.
	luminanceSum := 0.0.
	1 to: bits size do: [ :index |
			| pixel alpha |
			pixel := bits at: index.
			alpha := pixel bitShift: -24.
			alpha > 16 ifTrue: [
					| red green blue |
					red := ((pixel bitShift: -16) bitAnd: 255) / 255.0.
					green := ((pixel bitShift: -8) bitAnd: 255) / 255.0.
					blue := (pixel bitAnd: 255) / 255.0.
					opaqueCount := opaqueCount + 1.
					luminanceSum := luminanceSum + (Color r: red g: green b: blue) luminance ] ].
	opaqueCount = 0 ifTrue: [ ^ 0.0 ].
	^ luminanceSum / opaqueCount
]

{ #category : 'helpers' }
OntoUMLIconsTest >> darkOpaquePixelCountOf: aForm [

	| form32 bits darkCount |
	form32 := aForm asFormOfDepth: 32.
	form32 unhibernate.
	bits := form32 bits.
	darkCount := 0.
	1 to: bits size do: [ :index |
			| pixel alpha |
			pixel := bits at: index.
			alpha := pixel bitShift: -24.
			alpha > 16 ifTrue: [
					| red green blue |
					red := ((pixel bitShift: -16) bitAnd: 255) / 255.0.
					green := ((pixel bitShift: -8) bitAnd: 255) / 255.0.
					blue := (pixel bitAnd: 255) / 255.0.
					(Color r: red g: green b: blue) luminance < 0.35 ifTrue: [ darkCount := darkCount + 1 ] ] ].
	^ darkCount
]

{ #category : 'running' }
OntoUMLIconsTest >> tearDown [

	OPIcons resetIcons.
	super tearDown
]

{ #category : 'tests' }
OntoUMLIconsTest >> testOntoumlIconCachesPerThemeAndAdaptsInDarkThemes [

	| lightForm lightAlphas lightLuminance |
	lightForm := OPIconThemeAdapter useUITheme: PharoLightTheme new during: [
			             | firstLightForm secondLightForm |
			             OPIcons resetIcons.
			             firstLightForm := OntoUMLIcons ontoumlIcon.
			             secondLightForm := OntoUMLIcons ontoumlIcon.
			             self assert: firstLightForm isForm description: 'OntoUML icon must return a Form'.
			             self assert: firstLightForm extent equals: 16 @ 16.
			             self assert: secondLightForm identicalTo: firstLightForm.
			             firstLightForm ].
	lightAlphas := self alphaValuesOf: lightForm.
	lightLuminance := self averageOpaqueLuminanceOf: lightForm.

	{
		PharoDarkTheme new.
		DarkBlueTheme new } do: [ :darkTheme |
			OPIconThemeAdapter useUITheme: darkTheme during: [
					| darkForm cachedDarkForm refreshedDarkForm darkLuminance |
					darkForm := OntoUMLIcons ontoumlIcon.
					cachedDarkForm := OntoUMLIcons ontoumlIcon.
					self assert: cachedDarkForm identicalTo: darkForm.
					self deny: darkForm identicalTo: lightForm.
					self assert: darkForm extent equals: lightForm extent.
					self assert: (self alphaValuesOf: darkForm) equals: lightAlphas.
					self assert: (self darkOpaquePixelCountOf: darkForm) equals: 0.
					darkLuminance := self averageOpaqueLuminanceOf: darkForm.
					self assert: darkLuminance > lightLuminance description: 'Dark-adapted OntoUML icon must be brighter than its light variant'.
					self assert: darkLuminance > 0.48 description: 'Dark-adapted OntoUML icon must remain clearly visible on dark backgrounds'.

					OPDiagramTheme announceThemeChanged.
					refreshedDarkForm := OntoUMLIcons ontoumlIcon.
					self deny: refreshedDarkForm identicalTo: darkForm ] ]
]

{ #category : 'tests' }
OntoUMLIconsTest >> testOntoumlIconResolvesThroughIconProvider [

	| provider |
	self assert: OntoUMLIcons superclass identicalTo: OPUmlIcons.
	self assertCollection: OntoUMLIcons iconSelectors hasSameElements: #( #ontoumlIcon ).
	provider := OPIconProvider new.
	OPIconThemeAdapter useUITheme: PharoDarkTheme new during: [
			| resolvedIcon |
			OPIcons resetIcons.
			resolvedIcon := provider iconNamed: #ontoumlIcon ifAbsent: [ nil ].
			self assert: resolvedIcon isForm description: 'OPIconProvider must resolve #ontoumlIcon'.
			self assert: resolvedIcon identicalTo: OntoUMLIcons ontoumlIcon.
			self assert: (self darkOpaquePixelCountOf: resolvedIcon) equals: 0 ]
]

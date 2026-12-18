# OntoUML UFO-A

**OntoUML UFO-A** extends the [UML Class Editor](uml-class.md) with the Unified Foundational Ontology (UFO-A) profile for conceptual modeling, along with automated model verification, anti-pattern detection, modeling pattern wizards, and transformation to plain UML.

![OntoUML UFO-A Role Mixin Pattern example](../images/notation-ontouml.png)

## Palette and Stereotypes

OntoUML includes all standard [UML Class Editor](uml-class.md) tools, shortcuts (`C`, `A`, `O`, `S`, `G`), and quick-create adornments, plus dedicated OntoUML stereotype tools at the bottom of the palette:

- **Class stereotypes (13):** `Kind`, `SubKind`, `Phase`, `Role`, `Collective`, `Quantity`, `Relator`, `Mode`, `Quality`, `Category`, `Mixin`, `PhaseMixin`, `RoleMixin`.
- **Relationship stereotypes (10):** `Mediation`, `Characterization`, `Derivation`, `Material`, `DomainFormal`, `ComponentOf`, `MemberOf`, `Containment`, `SubCollectionOf`, `SubQuantityOf`.

Elements are color-coded automatically according to their OntoUML stereotype in both Light and Dark themes.

## Verification and Anti-Pattern Detection

Open **Model → Verification** to check your ontology against UFO-A rules:

- **Verify model:** Runs **9** OntoUML structural verification rules and highlights issues in a results window and on the diagram.
- **Detect anti-patterns:** Runs **20** OntoUML anti-pattern checks to spot common conceptual modeling pitfalls.
- **Remove highlights:** Clears verification and anti-pattern highlights from the diagram.

## Modeling Pattern Wizards

Open **Model → Patterns** to insert standard OntoUML patterns interactively instead of building them piece by piece. Available wizards include:

- **Relator and relation patterns:** **Characterisation pattern**, **Formal relation pattern**, **General relator pattern**, **Generic relator pattern**.
- **Generalization patterns:** **Generalization category pattern**, **Generalization mixin pattern**, **Generalization rolemixin pattern**.
- **Partition patterns:** **Partition category pattern**, **Partition mode pattern**, **Partition phase pattern**, **Partition relator pattern**, **Partition role pattern**, **Partition rolemixin pattern**, **Partition subkind pattern**.

## Transforming OntoUML to Plain UML

Click **Model → Transform to UML** to convert the active OntoUML model into a plain UML Class model. OpenPonk opens the transformed result in a new project window with all elements shown.

## OntoUML Settings

- **OntoUML Element Styles:** Customize stereotype colors for Light and Dark themes.
  - [Open OntoUML Element Styles](openponk://action/ontouml-styles) (menu: **OpenPonk → Settings → OntoUML Element Styles**).
- **OntoUML Verifications:** Enable or disable individual verification rules.
  - [Open OntoUML Verifications Settings](openponk://action/settings/ontoumlVerifications) (menu: **OpenPonk → Settings → OntoUML Verifications**).
- **OntoUML Anti-patterns:** Enable or disable individual anti-pattern detection rules.
  - [Open OntoUML Anti-patterns Settings](openponk://action/settings/ontoumlAntipatterns) (menu: **OpenPonk → Settings → OntoUML Anti-patterns**).

See [Settings and Appearance](../settings.md) for general theme and display preferences.

## Built-In Examples

Open an example directly inside OpenPonk, or select **OntoUML UFO-A** under **Quick Start** in **OpenPonk Project Browser**:

- [Open Blood Donation](openponk://template/OntoUMLPlugin/Blood%20Donation) — Complete domain ontology using kinds, phases, roles, relators, and mediations.
- [Open Role Mixin Pattern](openponk://template/OntoUMLPlugin/Role%20Mixin%20Pattern) — RoleMixin uniting individual and corporate customers through a contract relator.
- [Open Alcohol](openponk://template/OntoUMLPlugin/Alcohol) — Compact quantity and subkind example.

# Publications

This page provides publications related to the Full-Notch Creep Test Ontology (FNCTO), its predecessor OntoFNCT, the experimental foundations of the Full-Notch Creep Test, and the semantic representation of materials testing data.

The publications are grouped according to their relevance to FNCTO. Within each section, publications are listed in reverse chronological order.

## FNCT ontology and semantic FNCT data

The following publications describe the original OntoFNCT, semantic FNCT data representations, and workflows for transforming and evaluating data from Full-Notch Creep Test experiments.

### Implementation of OntoFNCT

This publication introduces the original Full-Notch Creep Test Ontology, describes its alignment with the FNCT test standard, and demonstrates the semantic representation and automated evaluation of experimental FNCT data:

- [Schilling, M., Marschall, N., Niebergall, U. and Böhning, M. – FAIR data in mechanical testing of polymers: Implementation of the full-notch creep test ontology (OntoFNCT) (2026)](https://doi.org/10.1016/j.rineng.2026.110549)

The publication provides the principal scientific foundation for OntoFNCT. FNCTO represents a revised and further developed version of this ontology, migrated to the PMD Core Ontology 3.x series and extended through updated definitions, classifications, alignments, and logical axioms.

### Digital FNCT data management

This publication addresses the modernization of FNCT data handling in polymer laboratories and the transition from conventional, file-based processing towards more efficient and interoperable data management:

- [Schilling, M., Marschall, N., Niebergall, U. and Böhning, M. – Modernizing FNCT data handling in polymer labs: Towards efficient management (2025)](https://doi.org/10.1016/j.commatsci.2025.114085)

This work is particularly relevant to the intended FNCTO workflow in which raw data, metadata, and evaluation results are transferred from FNCT testing systems into structured semantic representations.

## Experimental foundations: FNCT, PE-HD, and environmental stress cracking

The following publications provide experimental and materials-science foundations for the representation of FNCT experiments, high-density polyethylene, slow crack growth, and environmental stress cracking in FNCTO.

### Environmental effects of biodiesel and diesel

This publication investigates the effects of biodiesel and diesel on the environmental stress cracking behaviour of PE-HD. The work uses the FNCT together with fracture-surface analysis to examine the interaction between fluid sorption, material plasticization, crack propagation, and specimen failure:

- [Schilling, M., Marschall, N., Niebergall, U., Wachtendorf, V. and Böhning, M. – Unveiling effects of biodiesel and diesel on environmental stress cracking of PE-HD (2026)](https://doi.org/10.1002/pen.70239)

An earlier study compares the environmental stress cracking behaviour of PE-HD in biodiesel, conventional diesel, and standard surfactant solutions. It combines FNCT measurements with optical microscopy, laser scanning microscopy, and infrared spectroscopy:

- [Schilling, M., Marschall, N., Niebergall, U., Wachtendorf, V. and Böhning, M. – Characteristics of environmental stress cracking of PE-HD induced by biodiesel and diesel fuels (2024)](https://doi.org/10.1016/j.polymertesting.2024.108547)

These publications are relevant to the representation of test media, material–medium interactions, sorption, environmental conditions, fracture behaviour, and derived FNCT results.

### Craze and crack development in PE-HD

This publication examines the relationship between craze formation, crack length, slow crack growth, and the transition to ductile deformation in PE-HD. The study uses FNCT experiments and several complementary imaging techniques:

- [Schilling, M., Marschall, N., Meinel, D., Niebergall, U. and Böhning, M. – Relation of craze to crack length during slow crack growth phenomena in high-density polyethylene (2024)](https://doi.org/10.1002/pen.26698)

The concepts investigated in this work are relevant to FNCTO classes and relations concerning crack initiation, crack propagation, craze formation, fracture surfaces, failure mechanisms, and experimental observations.

### Crack propagation and fracture behaviour

This publication investigates crack propagation in PE-HD under environmental stress cracking conditions using several imaging techniques:

- Schilling, M., Niebergall, U., Alig, I., Oehler, H., Lellinger, D., Meinel, D. and Böhning, M. – Crack propagation in PE-HD induced by environmental stress cracking analysed by several imaging techniques. *Polymer Testing* 70, 544–555 (2018).

This publication characterizes and differentiates brittle and ductile fracture behaviour during environmental stress cracking. It also demonstrates the use of continuously recorded elongation data in addition to conventional time-to-failure results:

- [Schilling, M., Niebergall, U. and Böhning, M. – Full notch creep test (FNCT) of PE-HD: Characterization and differentiation of brittle and ductile fracture behavior during environmental stress cracking (ESC) (2017)](https://doi.org/10.1016/j.polymertesting.2017.09.043)

### Validation and verification of the FNCT

This publication discusses the validation and verification of the Full-Notch Creep Test for characterizing the environmental stress cracking behaviour of PE-HD in different liquid media:

- [Schilling, M., Böhning, M., Oehler, H., Alig, I. and Niebergall, U. – Environmental stress cracking of polyethylene high density (PE-HD) induced by liquid media: Validation and verification of the full-notch creep test (FNCT) (2017)](https://doi.org/10.1002/mawe.201700065)

These experimental publications provide important domain knowledge for defining FNCT-specific concepts, including test specimens, notches, test media, applied stresses, temperatures, elongation measurements, failure times, crack propagation, and fracture behaviour.

## Ontological foundations and semantic modelling

The following publications describe ontology engineering approaches and semantic modelling patterns relevant to the development of FNCTO.

### PMD Core Ontology 3.0

This publication introduces PMDco 3.0, the mid-level ontology that provides the principal ontological foundation for the current FNCTO implementation:

- [Schilling, M., von Hartrott, P., Waitelonis, J., Hanke, T., Birkholz, H., Beygi Nasrabadi, H., Razghandi, K., Zaripova, K., Thonagel, F., Neuhaus, F., Glauer, M., Vogt, L., Sack, H., Mädler, L., Bayerlein, B. and Eberl, C. – Semantic Modeling in Materials Science and Engineering With Platform MaterialDigital Core Ontology 3.0 (2026)](https://doi.org/10.1002/adem.71106)

PMDco 3.0 provides reusable semantic patterns for materials, material objects, processes, qualities, roles, functions, measurements, set points, information objects, and spatial entities. FNCTO specializes these general concepts for Full-Notch Creep Test experiments.

### Tensile Test Ontology

This publication presents the Tensile Test Ontology (TTO), an application ontology for the standard-compliant semantic representation of tensile testing. It provides a closely related example of ontology-based representation in mechanical materials testing:

- [Schilling, M., Bayerlein, B., von Hartrott, P., Waitelonis, J., Birkholz, H., Portella, P. D. and Skrotzki, B. – FAIR and structured data: A domain ontology aligned with standard-compliant tensile testing (2024)](https://doi.org/10.1002/adem.202400138)

The modelling of test specimens, testing processes, devices, test parameters, measurement data, and results in this work provides methodological guidance for FNCTO.

### Semantic integration of laboratory data

This publication demonstrates how experimental mechanical testing data from electronic laboratory notebooks can be lifted into interoperable semantic representations:

- [Schilling, M., Bruns, S., Bayerlein, B., Kryeziu, J., Schaarschmidtnd additional metadata in a knowledge graph.

### Ontology-based representation of experimental workflows

This publication introduces the Wet Chemical Synthesis Ontology (WCSO) and demonstrates semantic modelling of wet-chemical synthesis processes in an automated laboratory environment:

- [Schilling, M., Bresch, H., Bayerlein, B. and Ruehle, B. – WeChemSynOntology: Semantic modeling of wet chemical syntheses in a self-driving lab for nano- and advanced materials (2026)](https://doi.org/10.1039/D6DD00058D)

Although the represented experimental domain differs from FNCT, the work provides related modelling approaches for experimental workflows, materials, devices, roles, parameters, process steps, and machine-actionable laboratory data.

## Ontology resource

The original OntoFNCT ontology is available as a published semantic resource:

- [Schilling, M. – Full-Notch Creep Test Ontology (OntoFNCT)](https://doi.org/10.5281/zenodo.10972930)

The current FNCTO repository builds upon this earlier resource but introduces a revised namespace, an updated PMDco 3.x foundation, additional ontology alignments, revised definitions, updated class placement, and extended logical axioms.

## Further publications

A broader list of publications, datasets, and scholarly contributions by Markus Schilling is available at:

- [Markus Schilling – Publications](https://markusschilling.github.io/publications/publications/)
- [ORCID profile](https://orcid.org/0000-0002-7094-5371)
![Build Status](https://github.com/MarkusSchilling/fncto/actions/workflows/qc.yml/badge.svg)

# Full-Notch Creep Test Ontology (FNCTO)

<!--@Document_indicator: Text,links -->

Welcome to the **Full-Notch Creep Test Ontology (FNCTO)**, an application ontology for the semantic representation of Full-Notch Creep Test experiments and the resulting materials testing data.

FNCTO supports the structured representation of polymer materials, test specimens, specimen preparation, testing equipment, test conditions, measurement data, evaluation procedures, and derived results. It provides the concepts and relations needed to connect these elements within a consistent and machine-readable description of an FNCT experiment.

The ontology is intended in particular to support the mapping and script-based transformation of raw data and metadata from FNCT testing systems, laboratory records, and evaluation files into semantic representations. The resulting data can be integrated into knowledge graphs and subsequently queried, compared, validated, and reused across experiments, materials, testing environments, and data-processing workflows.

FNCTO is developed at the [Bundesanstalt für Materialforschung und -prüfung (BAM)](https://www.bam.de/) / Federal Institute for Materials Research and Testing in Berlin, Germany.

## Ontological foundations

FNCTO builds upon the [PMD Core Ontology (PMDco)](https://github.com/materialdigital/core-ontology), a mid-level ontology developed within the [Platform MaterialDigital](https://material-digital.de/). FNCTO is aligned with the PMDco 3.x series and specializes its general concepts for materials, processes, test specimens, testing equipment, measurements, values, and information objects for the FNCT domain.

The ontology also reuses relevant concepts from:

- the [PMD logistics module](https://github.com/materialdigital/application-ontologies/tree/main/log),
- the [NFDI Core Ontology](https://github.com/ISE-FIZKarlsruhe/nfdicore),
- and the Basic Formal Ontology (BFO) through its ontological foundations.

This alignment supports semantic interoperability with materials science ontologies, laboratory data models, research data infrastructures, and knowledge graphs.

## Ontology metadata

- **Title:** Full-Notch Creep Test Ontology
- **Abbreviation:** FNCTO
- **Namespace:** [https://w3id.org/fncto](https://w3id.org/fncto)
- **Prefix:** `fncto`
- **Entity IRI pattern:** `https://w3id.org/fncto/FNCTO_XXXXXXX`
- **Language:** OWL
- **Repository:** [https://github.com/MarkusSchilling/fncto](https://github.com/MarkusSchilling/fncto)
- **Latest release:** [fncto.owl](https://w3id.org/fncto/fncto.owl)
- **Editors’ version:** [fncto-edit.owl](https://github.com/MarkusSchilling/fncto/blob/main/src/ontology/fncto-edit.owl)
- **Human-readable documentation:** [https://MarkusSchilling.github.io/fncto/docs/](https://MarkusSchilling.github.io/fncto/docs/)
- **Persistent documentation link:** [https://w3id.org/fncto/docs](https://w3id.org/fncto/docs)
- **Ontology development framework:** [Ontology Development Kit (ODK)](https://github.com/INCATools/ontology-development-kit)
- **Developing institution:** [Bundesanstalt für Materialforschung und -prüfung (BAM)](https://www.bam.de/)
- **Issue tracker:** [https://github.com/MarkusSchilling/fncto/issues](https://github.com/MarkusSchilling/fncto/issues)

### Related publication

The original OntoFNCT and its use for FAIR data in polymer testing are described in:

> **FAIR data in mechanical testing of polymers: Implementation of the full-notch creep test ontology (OntoFNCT).**  
> *Results in Engineering*, 2026.  
> DOI: [10.1016/j.rineng.2026.110549](https://doi.org/10.1016/j.rineng.2026.110549)

The current FNCTO repository represents a revised and further developed version of this ontology. It is being migrated to the PMDco 3.x series and extended through updated definitions, classifications, axioms, and alignments with additional ontological resources.

## Main use case

The main use case of FNCTO is the semantic representation of data generated during the execution and evaluation of Full-Notch Creep Test experiments.

A typical FNCTO-supported workflow comprises:

1. collecting raw measurement data and metadata from an FNCT testing system;
2. collecting complementary information about the material, test specimen, specimen preparation, testing equipment, test conditions, and evaluation procedures;
3. mapping source data fields and values to terms from FNCTO and its imported ontologies;
4. transforming the mapped data into a machine-readable semantic representation;
5. connecting measurement values with units, test conditions, specimens, processes, and provenance information;
6. integrating raw measurement data with calculated or otherwise derived evaluation results;
7. validating the resulting semantic data;
8. loading the data into a knowledge graph;
9. and querying, comparing, analysing, and reusing FNCT data across experiments and materials.

One intended implementation is the fer of data directly from an FNCT testing system, together with associated evaluation data, into a semantic format based on FNCTO.

## Important links

- [FNCTO GitHub repository](https://github.com/MarkusSchilling/fncto)
- [Latest ontology release](https://w3id.org/fncto/fncto.owl)
- https://github.com/MarkusSchilling/fncto/blob/main/src/ontology/fncto-edit.owl
- [Ontology documentation](https://MarkusSchilling.github.io/fncto/docs/)
- [Persistent documentation link](https://w3id.org/fncto/docs)
- [Ontology classes and properties](https://MarkusSchilling.github.io/fncto/docs/)
- [Issue tracker](https://github.com/MarkusSchilling/fncto/issues)
- [Related OntoFNCT publication](https://doi.org/10.1016/j.rineng.2026.110549)

## Documentation

This documentation provides information about:

- the purpose and scope of FNCTO,
- the structure of the ontology,
- its ontological foundations and imported resources,
- the representation of FNCT experiments and resulting data,
- ontology development and contribution procedures.
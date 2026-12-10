![Build Status](https://github.com/MarkusSchilling/fncto/actions/workflows/qc.yml/badge.svg)

# Full-Notch Creep Test Ontology

The **Full-Notch Creep Test Ontology (FNCTO)** is an application ontology for the semantic representation of Full-Notch Creep Test (FNCT) experiments and the resulting materials testing data. Developed at the [Bundesanstalt für Materialforschung und -prüfung (BAM)](https://www.bam.de/) / Federal Institute for Materials Research and Testing in Berlin, Germany, FNCTO supports the structured representation, integration, and reuse of data generated during the testing of polymer materials under sustained tensile loading, typically in the presence of a surface-active medium.

FNCTO is designed to represent the complete experimental context of an FNCT. This includes the investigated polymer material, test specimen and specimen geometry, notch preparation, test equipment, applied load and stress, surrounding medium, temperature, test duration, failure behaviour, measurement data, evaluation procedures, and derived results. The ontology also supports the description of relevant roles, processes, entities, qualities, and information content entities associated with the preparation, execution, monitoring, and evaluation of an FNCT experiment.

The ontology provides a semantic basis for mapping heterogeneous FNCT data from testing instruments, laboratory records, evaluation files, databases, and other structured sources. Once mapped using FNCTO, these data can be transformed into harmonized, machine-readable knowledge graph representations. This enables FNCT data to be queried, compared, validated, integrated, and reused across different experiments, materials, testing environments, and data-processing workflows.

FNCTO builds upon the [PMD Core Ontology (PMDco)](https://github.com/materialdigital/core-ontology), a mid-level ontology developed within the [Platform MaterialDigital (PMD)](https://material-digital.de) and grounded in the Basic Formal Ontology (BFO). FNCTO is aligned with the PMDco 3.x series and specializes its general concepts for materials, processes, test specimens, testing equipment, properties, measurements, values, and information objects for the FNCT domain.

The ontology also reuses concepts from the [Laboratory Measurement Ontology (LOG)](https://github.com/materialdigital/application-ontologies/tree/main/log) and [NFDIcore](https://github.com/ISE-FIZKarlsruhe/nfdicore) where appropriate. This alignment supports semantic interoperability with existing materials science ontologies, laboratory data models, research data infrastructures, and knowledge graphs.

Rather than reintroducing general concepts already represented in these ontologies, FNCTO provides domain-specific classes, definitions, and axioms required for the semantic description of Full-Notch Creep Test experiments.

Technical documentation and ontology release artefacts will be made available through the persistent FNCTO namespace:

[https://w3id.org/fncto](https://w3id.org/fncto)

Complementary documentation optimized for human readability will be available through GitHub Pages:

[https://MarkusSchilling.github.io/fncto/docs/](https://MarkusSchilling.github.io/fncto/docs/) also linked through [https://w3id.org/fncto/docs](https://w3id.org/fncto/docs)

## Repository Content

[This repository](https://github.com/MarkusSchilling/fncto) contains the source files, release artefacts, documentation, and examples for the Full-Notch Creep Test Ontology.

The repository includes:

- ontology source files,
- ontology release files,
- imported modules from external ontologies,
- documentation for ontology terms,
- quality control and validation reports,
- SPARQL queries used for ontology quality control,
- and configuration files for ontology development and release workflows.

## Main Use Case

The main use case of FNCTO is the semantic representation of data generated during the execution and evaluation of Full-Notch Creep Test experiments.

A typical workflow supported by FNCTO includes:

1. collecting raw measurement data and metadata from an FNCT testing system,
2. collecting complementary information about materials, test specimens, specimen preparation, test conditions, equipment, and evaluation procedures,
3. mapping source data fields and values to terms from FNCTO and its imported ontologies,
4. transforming the mapped data into a machine-readable semantic representation,
5. linking measurement values to their units, test conditions, specimens, processes, and provenance,
6. integrating raw measurement data with calculated or otherwise derived evaluation results,
7. validating the completeness and logical consistency of the resulting data,
8. loading the semantic data into a knowledge graph,
9. and querying, comparing, analysing, and reusing FNCT data across experiments and materials.

One intended implementation is the script-based transfer of data directly from an FNCT testing system, together with associated evaluation data, into a semantic format based on FNCTO. In this workflow, FNCTO provides the terms and relations required to map the source data, describe their experimental context, and generate an integrated knowledge graph representation.

FNCTO may consequently support applications such as:

- automated transfer of FNCT testing data into semantic data infrastructures,
- harmonization of FNCT data originating from different instruments or laboratories,
- traceable linking of raw data, evaluation steps, and derived results,
- comparison of polymer materials and testing conditions,
- validation of required metadata and experimental information,
- integration of FNCT data with other materials testing data,
- and preparation of interoperable data for statistical analysis, modelling, simulation, or machine-learning workflows.

## Ontology Scope

FNCTO is intended to cover concepts required for the description of:

- polymer materials investigated by FNCT,
- test specimens and their geometries,
- specimen production and preparation,
- notch preparation and notch geometry,
- FNCT testing devices and associated components,
- applied forces, stresses, temperatures, and environmental conditions,
- surface-active media and other test environments,
- testing and measurement processes,
- temporal information and test duration,
- specimen deformation and failure,
- raw measurement data,
- calculated and derived quantities,
- evaluation processes and evaluation results,
- data provenance and source information,
- and the roles of materials, specimens, devices, and software within an FNCT workflow.

The scope may be extended as additional FNCT data sources, testing configurations, and application scenarios are integrated.

## Versions

### Stable release versions

The latest stable release of the ontology will be available at:

[https://w3id.org/fncto/fncto.owl](https://w3id.org/fncto/fncto.owl)

The corresponding persistent namespace and documentation entry point will be available at:

[https://w3id.org/fncto](https://w3id.org/fncto)

These persistent URLs is operational due to and based on the `fncto` namespace registration in the [w3id.org repository](https://github.com/perma-id/w3id.org) and the configured redirects point to the corresponding FNCTO resources. Therefore, the functionality of persistent URLs is also depending on the functionality of these redirects.

## Development

FNCTO is developed using the [Ontology Development Kit (ODK)](https://github.com/INCATools/ontology-development-kit).

Ontology development, import generation, quality control, documentation, and release artefact generation are managed through the ODK-based build system and the corresponding GitHub Actions workflows.

For an overview of the automated GitHub Actions workflows, see the [workflow documentation](.github/WORKFLOWS.md).

## Contact

Please use this GitHub repository's [Issue tracker](https://github.com/MarkusSchilling/fncto/issues) to:

- request new terms or classes,
- propose modifications or extensions,
- report modelling or documentation errors,
- report technical problems,
- or raise specific concerns related to the ontology.

When requesting a new term, please provide, where possible:

- the proposed term label,
- a textual definition,
- the intended use case,
- an example,
- and references or supporting domain information.

## Acknowledgements

This ontology repository was created using the [Ontology Development Kit (ODK)](https://github.com/INCATools/ontology-development-kit).

FNCTO builds upon the [PMD Core Ontology (PMDco)](https://github.com/materialdigital/core-ontology) and reuses relevant concepts from the [PMD logistics module](https://github.com/materialdigital/application-ontologies/tree/main/log) and the [NFDI Core Ontology](https://github.com/ISE-FIZKarlsruhe/nfdicore).

The ontology builds on concepts and modelling practices from materials testing, polymer science, semantic materials science, FAIR research data management, ontology engineering, and knowledge graph-based data integration.

FNCTO is developed at the [Bundesanstalt für Materialforschung und -prüfung (BAM)](https://www.bam.de/) / Federal Institute for Materials Research and Testing in Berlin, Germany.
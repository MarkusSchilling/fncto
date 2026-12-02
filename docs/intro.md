# Background to the Full-Notch Creep Test Ontology

## Why FNCTO exists

The Full-Notch Creep Test generates experimental data that must be interpreted together with detailed information about the tested material, test specimen, specimen preparation, testing equipment, environmental conditions, loading conditions, measurement procedures, and data evaluation.

In practice, these data are often distributed across several sources. Raw measurement data may be exported directly from the testing system, while specimen information, material designations, notch dimensions, test conditions, equipment metadata, and evaluation results may be stored separately in spreadsheets, laboratory records, databases, or manually created reports. The individual sources may use different structures, identifiers, naming conventions, units, and levels of metadata completeness.

This fragmentation makes it difficult to reconstruct the complete context of an experiment, compare results across test series, trace derived values back to their source data, and reuse FNCT data in automated analysis workflows. A numerical value such as a failure time or applied stress is only reliably interpretable when it remains connected to the corresponding specimen, material, test conditions, measurement process, evaluation method, and provenance information.

Materials testing therefore requires more than the storage of measurement values. Experimental data must be represented together with the entities and processes that produced them. They should also be described using consistent terminology and machine-readable relations so that both humans and software can interpret their meaning.

The **Full-Notch Creep Test Ontology (FNCTO)** provides this semantic layer. It enables FNCT data from heterogeneous sources to be mapped to shared concepts and transformed into structured, interoperable, and queryable representations.

## Experimental background

The **Full-Notch Creep Test (FNCT)** is a mechanical testing method used to investigate the resistance of polymer materials to the mechanisms slow crack growth (SCG) and environmental stress cracking (ESC) that occur under sustained tensile loading. It is particularly relevant to the characterization and comparison of polyethylene materials, although the underlying experimental concepts may also be applicable to other polymer systems.

In an FNCT experiment, a notched test specimen is subjected to a constant tensile load or a defined tensile stress. The test is commonly conducted at an elevated temperature and in a defined surrounding medium, frequently including a surface-active agent. The notch introduces a controlled stress concentration and promotes crack initiation at a defined region of the specimen.

The specimen remains under load until a specified termination condition is reached, typically specimen failure. The resulting failure time is an important test result, but it does not provide sufficient information when considered in isolation. Its interpretation depends on experimental parameters such as:

- the polymer material and its material history,
- the geometry and dimensions of the test specimen,
- the specimen production and preparation procedures,
- the number, position, depth, and geometry of the notches,
- the applied force and resulting stress,
- the testing temperature,
- the composition and concentration of the surrounding medium,
- the testing equipment and its configuration,
- the temporal course of the measurement,
- the observed failure behaviour,
- and the procedures used to calculate and evaluate the results.

Despite being frequently used for a rather quick comparing evaluation of polymer materials, FNCT data therefore describe more than a single material property. They represent the outcome of an experimental workflow comprising specimen production, specimen preparation, notching, conditioning, loading, measurement, failure observation, and data evaluation.

A semantic representation of FNCT experiments must preserve these relationships. It must connect a result to the tested specimen, the specimen to its material, the specimen preparation to the relevant processes and equipment, and the measurement data to the test process and the conditions under which they were generated.

## FNCTO in a nutshell

The **Full-Notch Creep Test Ontology (FNCTO)** is a use-case-driven application ontology for representing FNCT experiments and their resulting materials testing data.

FNCTO provides domain-specific concepts and relations for describing:

- polymer materials and material-related information,
- test specimens and their geometries,
- specimen production and preparation,
- notch preparation and notch characteristics,
- FNCT testing devices and associated components,
- applied loads, stresses, temperatures, and environmental conditions,
- testing and measurement processes,
- raw measurement data and time-dependent data series,
- specimen deformation and failure,
- evaluation procedures,
- calculated and derived quantities,
- test results,
- and provenance information.

The ontology is intended to provide a semantic connection between the physical experiment and its digital representation. It supports the transformation of instrument data, metadata, laboratory information, and evaluation results into an integrated knowledge graph.

FNCTO does not replace the original measurement files or evaluation software. Instead, it provides the concepts and relations required to describe their contents, identify their experimental context, and connect information originating from different source systems. Thus, it can be used agnostic to arbitrary analysis and data handling procedures.

## From testing system to knowledge graph

A central motivation for FNCTO is the script-based transformation of FNCT data into a semantic format.

An FNCT testing system may produce raw data such as timestamps, forces, displacements, temperatures, or status information. Additional scripts or evaluation software may calculate specimen stresses, failure times, deformation-related quantities, or statistical summaries. Other information, including material designations, specimen identifiers, notch dimensions, medium composition, or equipment metadata, may originate from separate laboratory records or databases.

Without a shared semantic model, these data remain dependent on the structure and terminology of their original files. FNCTO makes it possible to map the source fields to ontology terms and explicitly represent the relationships between the resulting entities.

A typical transformation workflow includes:

1. reading raw measurement data and metadata from the FNCT testing system;
2. reading complementary specimen, material, equipment, and evaluation information;
3. identifying the entities, processes, qualities, roles, and information objects represented in the source data;
4. mapping source fields and values to terms from FNCTO and its imported ontologies;
5. creating persistent identifiers for experiments, specimens, devices, datasets, and other relevant entities;
6. linking numerical values to their quantities, units, measurement processes, and experimental context;
7. connecting calculated results to the source data and evaluation processes from which they were derived;
8. validating the generated semantic representation;
9. and storing the resulting data in a knowledge graph.

The knowledge graph can then be queried without relying solely on the original arrangement of columns, worksheets, file names, or proprietary export formats.

For example, a query could retrieve all FNCT experiments that:

- investigated a particular polymer material,
- used specimens prepared with a specified notch depth,
- were performed at a selected temperature,
- used a particular surrounding medium,
- applied a stress within a defined range,
- were conducted using a specific testing device,
- or resulted in a failure time above or below a selected threshold.

The ontology therefore supports both the preservation of experimental context and the reproducible reuse of FNCT data.

## Foundations and ontology alignment

FNCTO is built upon the **PMD Core Ontology (PMDco)**, a mid-level ontology for materials science and engineering. FNCTO is aligned with the PMDco 3.x series and specializes relevant PMDco concepts for the representation of Full-Notch Creep Test experiments.

This foundation provides a common semantic backbone for representing:

- material entities,
- processes,
- roles,
- qualities and quantities,
- measurements,
- values and units,
- devices and equipment,
- information content entities,
- and relations between experimental inputs, outputs, participants, and results.

FNCTO does not redefine these general concepts when suitable terms are already available from PMDco or another imported ontology. Instead, it introduces FNCT-specific classes where the domain requires a more specialized representation.

Relevant concepts are also reused from the **PMD logistics module** and the **NFDI Core Ontology**. Together, these ontological resources support the connection of FNCT-specific descriptions with broader representations of materials science, laboratory infrastructures, research data, organizations, and provenance.

Through PMDco and its upper-level foundation, FNCTO follows modelling principles derived from the **Basic Formal Ontology (BFO)**. This helps distinguish between, for example:

- a physical test specimen and information about that specimen,
- a testing process and the device participating in that process,
- a material property and the value describing that property,
- a measurement process and the measurement result it generates,
- and an entity and the role it bears within a specific experimental context.

These distinctions are important for creating knowledge graphs that are logically consistent and suitable for automated reasoning.

## What you gain by using FNCTO

> ### 1) Integrated representation of the complete FNCT experiment
>
> FNCTO connects materials, specimens, preparation processes, testing devices, test conditions, measurements, evaluation procedures, and results within a single semantic representation. This reduces the fragmentation that arises when experimental information is distributed across instrument exports, spreadsheets, databases, and laboratory records.

> ### 2) Traceability from results to source data
>
> Calculated and evaluated results can be linked to the raw data, specimens, experimental processes, and evaluation procedures from which they were derived. This makes the origin of a result easier to inspect and supports reproducibility and auditing.

> ### 3) Consistent mapping of heterogeneous source data
>
> Data fields from different FNCT systems, evaluation scripts, and laboratory data structures can be mapped to shared ontology terms. Source-specific labels can therefore be translated into a common semantic representation without requiring every source system to use the same schema.

> ### 4) FAIR and machine-readable testing data
>
> FNCTO supports the description of identifiers, units, provenance, experimental conditions, and relations between data and physical entities. This improves the findability, accessibility, interoperability, and reusability of FNCT data.

> ### 5) Validation of experimental context
>
> Semantic data can be checked for missing or inconsistent information. Validation rules may identify, for example, a measurement value without a unit, a test result without an associated specimen, or an experiment without a documented temperature or applied load.

> ### 6) Queryable knowledge graphs
>
> FNCT data represented using FNCTO can be queried across files, experiments, materials, and test series. Users can compare results under selected conditions, find experiments involving particular materials or devices, and inspect the provenance of individual data points.

> ### 7) Reuse in analysis and data-driven workflows
>
> Harmonized semantic data can provide a structured basis for statistical analysis, materials comparison, modelling, simulation, and machine-learning workflows. The ontology does not by itself determine whether a dataset is suitable for these purposes, but it helps make the relevant experimental context and data provenance explicitly available.

## Relationship to OntoFNCT

FNCTO is a revised and further developed version of the previously created [**OntoFNCT** ontology](https://github.com/MarkusSchilling/ontoFNCT).

The original OntoFNCT demonstrated how an application ontology can support FAIR data practices in the context of polymer mechanical testing and the Full-Notch Creep Test. Its implementation and use are described in the publication:

> **FAIR data in mechanical testing of polymers: Implementation of the full-notch creep test ontology (OntoFNCT).**  
> *Results in Engineering*, 2026.  
> DOI: [10.1016/j.rineng.2026.110549](https://doi.org/10.1016/j.rineng.2026.110549)

## Intended users

FNCTO is intended for:

- researchers conducting or evaluating FNCT experiments,
- laboratory personnel managing polymer testing data,
- ontology engineers developing materials science application ontologies,
- research software engineers implementing data transformation pipelines,
- data stewards preparing materials testing data according to FAIR principles,
- and developers integrating experimental data into knowledge graphs or other semantic infrastructures.

Users do not necessarily need to interact directly with OWL files. FNCTO can also be used indirectly through mapping configurations, transformation scripts, validation tools, database interfaces, or software applications that implement its semantic model.

## Scope and limitations

FNCTO focuses on the description of Full-Notch Creep Test experiments and the data generated during their preparation, execution, monitoring, and evaluation.

The ontology provides a semantic model for experimental data, but it does not prescribe:

- a particular FNCT testing device,
- a specific raw-data file format,
- a single evaluation script or software package,
- a laboratory information management system,
- or one mandatory knowledge graph implementation.

FNCTO is also not intended to reproduce all general concepts from polymer science, mechanics, metrology, research data management, or laboratory infrastructure. Such concepts should be reused from established ontologies whenever appropriate.

The scope of FNCTO may be extended as additional test configurations, data sources, evaluation procedures, and application scenarios are incorporated.
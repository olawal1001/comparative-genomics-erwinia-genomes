# Effects of Antiphage Defense Systems on Mobile Genetic Elements Present in Erwinia


Comparative genomics workflow for *Erwinia* assemblies (`ncbi_dataset/data/GCA_*`), pairing genome quality control, anti-phage defense profiling, plasmid and mobile genetic element (MGE) characterization, viral/phage clustering, and downstream R analysis.

## Workflow

![Workflow](doc/workflow%20diagram.jpeg)

## Key Insights

1. Antiphage defense systems in *Erwinia* spp. are associated with reduced infection rates by bacteriophages.
2. Defense systems display a potential broad-spectrum restriction across multiple mobile genetic element types, not limited to bacteriophages.
3. Mobile genetic elements (e.g., plasmids) can carry plant virulence factors and pathogenicity traits.
4. The presence of defense systems in *Erwinia* spp. does not reduce the occurrence of pathogenicity-associated genes in *Erwinia* genomes.

## Roadmap at a Glance

| Stage | Track | Tool / Step | Role in Workflow | Script | Key Outputs |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 0 | Input | **NCBI Database** | *Erwinia* genome assemblies | — | `ncbi_dataset/data/GCA_*` |
| 1 | Genome QC | **CheckM2** | Completeness & contamination filtering | `scripts/checkm2.sh` | Quality table & QC-passed genome list |
| 2a | Defense | **DefenseFinder** | Anti-phage defense system detection | `scripts/defensefinder.sh` | Defense system hit tables |
| 2b | Plasmids | **Plasmid finders** | Plasmid identification (e.g., geNomad plasmid calls, PlasmidFinder, Platon) |  | Plasmid contigs & summary table |
| 2c | MGE Functions | **mobileOG-db** | Integrases, transposases, conjugation & MGE functions | | Annotated MGE functional tables |
| 3 | Viral / Phage | **geNomad** | Virus / provirus & MGE screening | `scripts/genomad.sh` | Candidate viral sequences & taxonomy |
| 4 | Viral QC | **CheckV** | Viral completeness, host trimming & quality tiers | `scripts/checkv.sh` | Quality summary & filtered viral set |
| 5 | Viral Taxonomy | **vConTACT3** | Viral OTUs (vOTUs) & viral clusters (VCs) | `scripts/vcontact2.sh` `scripts/mmseq2.sh` | Network clusters & vOTU assignments |
| 6 | Integration | **R Analysis** | Cross-table synthesis, stats & figures | `R` | Summary tables & figures, Statistics (p-value)|

## Repository Layout

```text
erwinia-defense-systems-mge/
├── README.md
├── docs/
│   └── workflow.png
├── envs/
│   ├── checkm2.yml
│   ├── defensefinder.yml
│   ├── mobileog.yml
│   ├── genomad.yml
│   ├── checkv.yml
│   └── vcontact3.yml
├── scripts/
│   ├── checkm2_qc.sh
│   ├── defensefinder.sh
│   ├── genomad.sh
│   ├── mmseq2
│   ├── checkv.sh
│   └── vcontact2.sh
├── R/
├── results/
└── ncbi_dataset/data/




### Key Insights
 1. Antiphage defense systems in Erwinia spp. are associated with reduced infection rates by bacteriophages
 2. Defense systems display a potential broad-spectrum restriction across multiple mobile genetic element types, not limited to bacteriophages
 3. Mobile genetic elements, e.g., plasmids,  can carry plant virulence factors and pathogenicity traits
 4. Defense systems presence in Erwinia spp.  does not reduce the occurrence of pathogenicity-associated genes in Erwinia genomes 




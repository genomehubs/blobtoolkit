# BlobToolKit v4.6.0

[![License: MIT](https://img.shields.io/github/license/genomehubs/blobtoolkit?color=007ec6&logo=mit)](https://opensource.org/licenses/MIT)&nbsp;&nbsp;[![CI](https://img.shields.io/github/actions/workflow/status/genomehubs/blobtoolkit/conditional-workflow.yml?branch=main&label=CI&color=blue&logo=github)](https://github.com/genomehubs/blobtoolkit/actions)&nbsp;&nbsp;[![Zenodo](https://img.shields.io/badge/zenodo-10.5281%2Fzenodo.2276724-0f4c81?logo=zenodo)](https://doi.org/10.5281/zenodo.2276724)&nbsp;&nbsp;[![Docker](https://img.shields.io/badge/Docker-v4.6.0-2496ed?logo=docker)](https://hub.docker.com/r/genomehubs/blobtoolkit)&nbsp;&nbsp;[![Conda (bioconda)](https://img.shields.io/conda/vn/bioconda/blobtoolkit?color=44aa44&logo=anaconda)](https://anaconda.org/bioconda/blobtoolkit)&nbsp;&nbsp;[![PyPI](https://img.shields.io/pypi/v/blobtoolkit?color=3775a9&logo=pypi)](https://pypi.org/project/blobtoolkit/)&nbsp;&nbsp;[![Run with Nextflow](https://img.shields.io/badge/Run-Nextflow-0dc09d?logo=nextflow)](https://pipelines.tol.sanger.ac.uk/blobtoolkit)

<!--

[![Contributors](https://img.shields.io/github/contributors/genomehubs/blobtoolkit?color=6f42c1&logo=github)](https://github.com/genomehubs/blobtoolkit/graphs/contributors)
-->

BlobToolKit provides a platform for identifying, separating and removing cobiont and contaminant data from genome sequencing datasets and assemblies, with the aim of helping researchers ensure that a genome assembly represents a cohesive set of data from a single target taxon.

BlobToolKit is intended to be used during the process of genome assembly QC and refinement and as a reporting tool to demonstrate the overall quality of a genome. The main toolkit comprises the `blobtools` command line tool, an interactive web-based viewer, backed by a RESTful API, and a collection of scripts used by the BlobToolKit pipeline.

[![BlobToolKit viewer](https://img.shields.io/badge/BlobToolKit-viewer-9c528b.svg)](https://blobtoolkit.genomehubs.org/view)<br/>
We host a public viewer instance at [blobtoolkit.genomehubs.org/view](https://blobtoolkit.genomehubs.org/view) with processed datasets for over 10k public genome assemblies. The quickest way to get started is to use the public viewer to explore an [example assembly dataset](https://blobtoolkit.genomehubs.org/view/dataset/CAJIMH01).

[![Run with Nextflow](https://img.shields.io/badge/Run-Nextflow-0dc09d?logo=nextflow)](https://pipelines.tol.sanger.ac.uk/blobtoolkit)<br/>To Run BlobToolKit on your own data, the `blobtools` command line tool supports direct import of assembly and analysis files from commonly used tools. However, we recommend using the [latest BlobToolKit pipeline](https://pipelines.tol.sanger.ac.uk/blobtoolkit) via Nextflow to run and process the analyses to enable the full feature set of the interactive viewer. This is the actively supported version of the pipeline as used in production by the [Tree of Life Programme](https://www.sanger.ac.uk/programme/tree-of-life/) at the [Wellcome Sanger Institute](https://www.sanger.ac.uk).

## Publications

### _Main paper introducing BlobToolKit_

> <details><summary><b>BlobToolKit — Interactive quality assessment of genome assemblies.</large></b></summary>Challis R, Richards E, Rajan J, Cochrane G, Blaxter M. G3 (2020) 10(4):1361–1374.<br/>DOI: <a>https://doi.org/10.1534/g3.119.400908</a></details>
>
> [![BlobToolKit paper](https://img.shields.io/badge/G3-Challis_et_al._2020-9c528b.svg)](https://doi.org/10.1534/g3.119.400908) [![Endpoint Badge](https://img.shields.io/endpoint?url=https%3A%2F%2Fapi.juleskreuer.eu%2Fcitation-badge.php%3Fshield%26doi%3D10.1534%2Fg3.119.400908&style=flat&color=9c528b&label=citations)](https://scholar.google.com/scholar?cites=4263476000213818150&as_sdt=2005&sciodt=0,5&hl=en)

### _Formal description and analysis of snail plots_

> <details><summary><b>Snail plots are badges of genome assembly quality.</b></summary>Challis R, Blaxter M. BioRxiv 2025.11.20.689594<br/>DOI: <a>https://doi.org/10.1101/2025.11.20.689594</a></details>
>
> [![Snail plot paper](https://img.shields.io/badge/BioRxiv-Challis,_Blaxter_2025-9c528b.svg?logo=biorxiv)](https://doi.org/10.1101/2025.11.20.689594)

## Running BlobToolKit

**[Use the Nextflow pipeline](https://pipelines.tol.sanger.ac.uk/blobtoolkit)**  
[![Run with Nextflow](https://img.shields.io/badge/Run-Nextflow-blue?logo=nextflow)](https://pipelines.tol.sanger.ac.uk/blobtoolkit)

The recommended way to run a full set of analyses for BlobToolKit is via the [sanger-tol/blobtoolkit](https://pipelines.tol.sanger.ac.uk/blobtoolkit) NextFlow pipeline.

## Documentation site (local preview)

The documentation lives in the docs directory and can be previewed locally with Jekyll.

```
cd docs
bundle install
bundle exec jekyll serve
```

Then open http://localhost:4000.

## About

Similar to [BlobTools v1](https://github.com/DRL/blobtools), **BlobTools2** is a command line tool designed to aid genome assembly QC and contaminant/cobiont detection and filtering. In addition to supporting interactive visualisation, a motivation for this reimplementation was to provide greater flexibility to include new types of information, such as [BUSCO](https://busco.ezlab.org) results and [BLAST](https://blast.ncbi.nlm.nih.gov/Blast.cgi) hit distributions.

**BlobToolKit** supports command-line filtering of datasets, assembly files and read files based on values or categories assigned to assembly contigs/scaffolds through the `blobtools filter` command. Interactive filters and selections made using the [BlobToolKit Viewer](https://github.com/blobtoolkit/viewer) can be reproduced on the command line and used to generate new, filtered datasets which retain all fields from the original dataset.

**BlobToolKit** is built around a file-based data structure, with data for each field contained in a separate `JSON` file within a directory (`BlobDir`) containing a single `meta.json` file with metadata for each field and the dataset as a whole. Additional fields can be added to an existing `BlobDir` using the `blobtools add` command, which parses an input to generate one or more additional `JSON` files and updates the dataset metadata. Fields are treated as generic datatypes, `Variable` (e.g. gc content, length and coverage), `Category` (e.g. taxonomic assignment based on BLAST hits) alongside `Array` and `MultiArray` datatypes to store information such as start, end, [NCBI](https://www.ncbi.nlm.nih.gov) taxid and bitscore for a set of blast hits to a single sequence. Support for new analyses can be added to **BlobTools2** by creating a new python module with an appropriate `parse` function.

To learn more about the development of the BlobTools approach, take a look at the papers by [Laetsch DR and Blaxter ML, 2017](https://f1000research.com/articles/6-1287/v1) and [Kumar et al., 2013](https://dx.doi.org/10.3389%2Ffgene.2013.00237).

## Installing

As of version 3.0.0, BlobTools2 and a local version of the BlobToolKit Viewer can be installed with:

```
pip install blobtoolkit
```

The `blobtools view`command requires firefox or a chromium-based browser to start the interactive viewer or to generate plots from the command line, these can be installed with:

```
conda install -c conda-forge firefox geckodriver
```

On MacOS, Xquartz is required to provide an X-windows environment. This can be installed without root sure privileges using:

```
brew install xquartz
```

## Example commands

Start the Viewer with an example dataset by using `_` as the dataset name (visit the URL shown in the command output)

```
blobtools view --local _
```

Generate a table of contigs in a filtered BlobDir:

```
blobtools filter --param length--Min=1000000 --table table.tsv /path/to/BlobDir
```

Generate a snail plot from a hosted BlobDir:

```
blobtools view --view snail --host https://blobtoolkit.genomehubs.org mSciVul1_1
```

To use a chromium-based browser (e.g. Google Chrome) in place of firefox, add `--driver chromium`

```
blobtools view --view snail --host https://blobtoolkit.genomehubs.org --driver chromium mSciVul1_1
```

See the [tutorial](https://blobtoolkit.genomehubs.org/blobtools2/blobtools2-tutorials/) for details.

## Docker images

A set of Docker images are available from dockerhub:

- `genomehubs/blobtoolkit-blobtools` contains the blobtools executable, which includes the `blobtools view` command to run the Viewer and API
- `genomehubs/blobtoolkit` contains the blobtools executable along with all pipline dependencies
- `genomehubs/blobtoolkit-api` contains a standalone version of the BlobToolKit API
- `genomehubs/blobtoolkit-viewer` contains a standalone version of the BlobToolKit Viewer

The example commands above can all be run using the `genomehubs/blobtoolkit-blobtools` image. To access the API and Viewer running inside the container, it is necessary to map the default ports, 8000 and 8001:

```
docker run -it --rm --name blobtools -p 8000:8000 -p 8001:8001 genomehubs/blobtoolkit-blobtools:latest blobtools view --local _
```

## BlobToolKit pipeline

```mermaid
%%{ init: { 'flowchart': { 'curve': 'step' } } }%%
flowchart TD
    Assembly:::inputclass@{ shape: document, label: "Assembly *FASTA*"} --> windowmasker:::processclass
    windowmasker --> MaskedAssembly:::fileclass@{ shape: document, label: "Masked assembly *FASTA*"}
    MaskedAssembly --> BUSCO:::processclass
    BUSCO --> BuscoFullTable:::fileclass@{ shape: documents, label: "BUSCO full table *TSV*"}
    MaskedAssembly --> chunk_fasta:::processclass
    BuscoFullTable --> chunk_fasta
    NT:::inputclass@{ shape: database, label: "NCBI\nnt"} -.-> blastn:::processclass
    chunk_fasta --> BuscoRegions:::fileclass@{ shape: documents, label: "BUSCO regions *FASTA*"}
    BUSCO --> BuscoSequences:::fileclass@{ shape: documents, label: "BUSCO sequences *FASTA*"}
    BuscoSequences --> extract_busco_genes:::processclass
    extract_busco_genes --> BuscoGenes:::fileclass@{ shape: documents, label: "BUSCO genes *FASTA*"}
    Uniprot:::inputclass@{ shape: database, label: "UniProt\nUniRef 90"} --> blastx[diamond blastx]:::processclass
    MaskedAssembly --> minimap2:::processclass
    Reads:::inputclass@{ shape: documents, label: "Read *FASTQ*"} --> minimap2
    minimap2 --> CRAM:::fileclass@{ shape: documents, label: "mapped reads *BAM*/*CRAM*"}
    BuscoRegions --> blastx
    BuscoGenes --> blastp[diamond blastp]:::processclass
    Uniprot --> blastp
    blastx --> blastxOut:::fileclass@{ shape: document, label: "blastx results *TSV*"}
    blastp --> blastpOut:::fileclass@{ shape: document, label: "blastp results *TSV*"}
    blastxOut --> filter_chunks:::processclass
    BuscoRegions --> filter_chunks
    filter_chunks -.-> filteredChunks:::fileclass@{ shape: document, label: "no-hit regions *FASTA*"}
    blastn -.-> blastnOut:::fileclass@{ shape: document, label: "blastn results *TSV*"}
    filteredChunks -.-> blastn
    CRAM --> blobtk_depth[blobtk depth]:::processclass
    blobtk_depth --> readDepth:::fileclass@{ shape: documents, label: "read coverage depth *BED*"}
    BuscoFullTable --> count_busco_genes:::processclass
    MaskedAssembly --> fasta_windows:::processclass
    count_busco_genes --> BuscoGeneCounts:::fileclass@{ shape: document, label: "BUSCO gene counts *BED*"}
    fasta_windows --> KmerStats:::fileclass@{ shape: documents, label: "kmer stats *BED*"}
    BuscoGeneCounts --> combine_outputs:::processclass
    KmerStats --> combine_outputs
    NCBITaxonomy:::inputclass@{ shape: database, label: "NCBI taxonomy"} --> blobtools_create[blobtools create]:::processclass
    blastpOut --> blobtools_create
    blastxOut --> blobtools_add
    blastnOut --> blobtools_add
    readDepth --> combine_outputs
    combine_outputs --> kbStats:::fileclass@{ shape: document, label: "1kb assembly stats *BED*"}
    kbStats --> window_stats:::processclass
    window_stats --> windowStats:::fileclass@{ shape: documents, label: "100kb, 1Mb, 1% & 10% window stats *BED*"}
    windowStats --> blobtools_create
    blobtools_create --> BlobDir:::fileclass@{ shape: documents, label: "Initial *BlobDir*"}
    NCBITaxonomy --> blobtools_add
    BlobDir --> blobtools_add[blobtools add]:::processclass
    BlobDir --> blobtools_filter[blobtools filter --summary]:::processclass
    BlobDir --> blobtk_plot[blobtk plot]:::processclass
    blobtools_add --> FullBlobDir:::fileclass@{ shape: documents, label: "Complete *BlobDir*"}
    blobtools_filter --> FullBlobDir
    blobtk_plot --> FullBlobDir

    classDef inputclass fill:#f969,stroke-width:4px
    classDef processclass fill:#96f9,stroke-width:4px
    classDef fileclass fill:#6f99,stroke-width:4px
    classDef default stroke-width:4px;
    linkStyle default stroke-width:4px;

```

The BlobToolKit pipeline can be run by creating a YAML config file and environment variables to the `genomehubs/blobtoolkit` docker image.

```sh
# Set name of directory in which config.yaml file can be found
# The file should be available at /path/to/datasets/$ACCESSION/config.yaml
ACCESSION=GCA_963082805.1
# Set maximum number of threads to use
THREADS=16
# Set TRANSFER=true to remove intermediate files and place results in a separate directory
# at /path/to/output/<PREFIX>, where PREFIX is taken from assembly.prefix in config.yaml
# The final BlobDir will be available as /path/to/output/$PREFIX/PREFIX.tar
TRANSFER=true
docker run --rm \
    --name btk-$ACCESSION \
    -e ASSEMBLY=$ACCESSION \
    -e THREADS=$THREADS \
    -e TRANSFER=$TRANSFER \
    -v /path/to/datasets:/blobtoolkit/datasets \
    -v /path/to/databases:/blobtoolkit/databases \
    -v /path/to/output:/blobtoolkit/output \
    genomehubs/blobtoolkit:$RELEASE
```

Example config.yaml file:

```yaml
assembly:
  accession: GCA_963082805.1
  level: chromosome
  prefix: CAUJBB01
  scaffold-count: 197
  span: 377570513
busco:
  basal_lineages:
    - eukaryota_odb10
    - bacteria_odb10
    - archaea_odb10
  download_dir: /blobtoolkit/databases/busco_2021_06
  lineages:
    - endopterygota_odb10
    - insecta_odb10
    - arthropoda_odb10
    - metazoa_odb10
    - eukaryota_odb10
    - bacteria_odb10
    - archaea_odb10
reads:
  coverage:
    max: 30
  paired: []
  single:
    - base_count: 25744115650
      file: /blobtoolkit/datasets/GCA_963082805.1/reads/ERR11263500.fastq.gz
      platform: PACBIO_SMRT
      prefix: ERR11263500
settings:
  blast_chunk: 100000
  blast_max_chunks: 10
  blast_min_length: 1000
  blast_overlap: 0
  stats_chunk: 1000
  stats_windows:
    - 0.1
    - 0.01
    - 100000
    - 1000000
  taxdump: /blobtoolkit/databases/taxdump_2021_06
  tmp: /tmp
similarity:
  blastn:
    name: nt
    path: /blobtoolkit/databases/nt_2021_06
  defaults:
    evalue: 1.0e-10
    import_evalue: 1.0e-25
    max_target_seqs: 10
    taxrule: buscogenes
  diamond_blastp:
    import_max_target_seqs: 100000
    name: reference_proteomes
    path: /blobtoolkit/databases/uniprot_2021_06
    taxrule: blastp=buscogenes
  diamond_blastx:
    name: reference_proteomes
    path: /blobtoolkit/databases/uniprot_2021_06
taxon:
  name: Hemicrepidius niger
  taxid: "869179"
version: 1
```

## Contributing

If you find a problem or want to suggest a feature, please submit an issue.

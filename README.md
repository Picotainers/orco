# orco

Docker container for ORCO: Ollivier-Ricci curvature for omic data analysis.

## Upstream

- Upstream repository: https://github.com/aksimhal/ORC-Omics
- Oxford Bioinformatics paper: https://doi.org/10.1093/bioinformatics/btaf093

## Description

ORCO is a Python package for Ollivier-Ricci curvature analysis on biological networks with node weights derived from omics data.

## Container image

```bash
docker pull picotainers/orco:latest
```

## Usage

Run a small curvature calculation on a toy graph:

```bash
docker run --rm picotainers/orco:latest -c "import networkx as nx; from orcomics.ORC import orc_omics; G=nx.path_graph(4); nx.set_node_attributes(G, 1.0, name='weight'); result=orc_omics(G); print({str(k): round(v, 6) for k, v in sorted(result.items())})"
```

Open a Python session with the package preinstalled:

```bash
docker run --rm -it picotainers/orco:latest
```

## Runtime notes

- The image installs the published `orcomics` Python package version `0.1.2`.
- The default entrypoint is `python`, so pass `-c`, a script path, or mount notebooks/data as needed.

# Eukaryotic genome assembly | P07

Reproducible comparison of short- and long-read assembly on an independently generated 1.2 Mb reference. BUSCO is assessed separately on a public biological control.

## Observed results

| Metric | SPAdes | Flye | hifiasm |
|---|---:|---:|---:|
| Contigs | 8 | 1 | 1 |
| N50 (bp) | 148654 | 1199377 | 1199605 |
| Genome fraction (%) | 99.438 | 99.948 | 99.967 |
| Misassemblies | 0 | 0 | 0 |

![N50](figures/n50.svg)

BUSCO 5.4.7, eukaryota_odb10: 238/255 complete (93.3%), 3 fragmented, 14 missing, on public RefSeq GCF_000146045.2, not on the simulated assembly.

![BUSCO](figures/busco.svg)

## Reproduce

Requires Python 3, Conda and environments `getorganelle` (SPAdes 3.15.5), `flye`, `hifasm`, `quast`; names refer to local environment aliases, not portable package locks. Adapt the aliases in the driver to your installation. No sequences are distributed.

```bash
python3 scripts/benchmark.py --self-test
python3 scripts/benchmark.py --env-root /path/to/envs --out results --threads 4 --memory-gb 12
```

For BUSCO, obtain the genome and lineage from the exact URLs in `evidence/public_sources.tsv` and `evidence/busco_source.tsv`, decompress the genome and unpack the lineage, activate the BUSCO environment, then run `bash scripts/run_busco.sh genome.fna eukaryota_odb10 results/busco_control`. Verify downloaded hashes. Raw logs remain local.

## Limitations

Synthetic reads use a substitution-only model, not platform-calibrated errors. Short-read mutations are rounded down per read at the chosen rate. QUAST comparison is not a general technology ranking. Hi-C and Pore-C scaffolding remain unvalidated. Integrated driver combines previously successful steps; external tools have not been rerun after packaging. See [evidence](evidence/) and [contributors](CONTRIBUTORS.md).

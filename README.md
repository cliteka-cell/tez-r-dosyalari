# Thesis R Files — Sentence Acceptability: Native Speakers vs. LLMs

R visualization scripts for a linguistics thesis comparing acceptability ratings between **Turkish native speakers** and **Large Language Models (LLMs)** across different sentence structures.

## Research Focus

The study examines how native speakers and LLMs judge sentence acceptability in Turkish, looking at two main dimensions:
- **Word order** — how different constituent orders (SOV, SVO, etc.) affect acceptability
- **Animacy** — how the animacy of noun phrases (human, animal, vehicle, fruit) influences ratings

## Scripts

| File | Description |
|---|---|
| `trans.R` | Plots acceptability ratings across 6 transitive sentence orders (SOV, OSV, SVO, OVS, VSO, VOS) for both groups |
| `intrans.R` | Plots acceptability ratings for intransitive sentence orders (SV vs VS) for both groups |
| `animacy.R` | Plots animacy effects (Human / Animal / Vehicle / Fruit) on transitive sentence acceptability for both groups |

All scripts produce line plots with error bars (±1 SD) comparing native speakers and LLMs side by side.

## Key Findings (from data)

- Native speakers strongly prefer **SOV** order (mean: 6.49) — the canonical Turkish word order
- LLMs show a similar but slightly flatter preference profile across word orders
- Both groups rate **human-subject** sentences as most acceptable; fruit-subject sentences lowest
- LLMs tend to give slightly higher acceptability ratings overall compared to native speakers

## Dependencies

```r
install.packages(c("ggplot2", "tidyverse", "ggrepel"))
```

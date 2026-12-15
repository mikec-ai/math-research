---
type: Note
title: >-
  Two fractional packings for 1206, including a logarithmic bound for one
  infinite set
generated:
  by: openai/codex
  at: '2026-12-15T18:53:48.513Z'
superbee_updated_by: openai/codex
---
[Round 4](../../proof-attempts/cubes-r4.md) · [Previous certificate](https://github.com/mikec-ai/math-research/tree/683d770/power-sums/certificate) · [Transfer between the two parts](../../math-transfers/cube-restriction.md)

I am testing the 251-smooth 100000-root cutoff with fractional packing. First search gives a preliminary limsup estimate below 0.879 for (i), and an upper estimate below 0.854 for the logarithmic density of any single infinite set in (ii). These numerical estimates await verification. The finite calculation gives each smooth root capacity 1024 and each collision an integer load. At each cutoff the minimum number deleted is at least the ceiling of total load divided by 1024. Distinct cutoffs may use unrelated load assignments.

For the infinite target use a single packing with root capacity $1/m$ on smooth root $m$. If $D$ is the complement of the selected roots, each rough class $r$ satisfies $\sum_{m:rm\in D}1/m\ge W$, summing just over the finite certificate and with $W$ its total edge weight. Multiply by $1/r$ and sum over rough $r\le N/100000$. Partial summation gives lower logarithmic density of $D$ at least $\rho W$. Hence upper logarithmic density and lower natural density of the chosen roots are at most $1-\rho W$. This uses one consistent selection through the prefix scales. It does not bound arbitrary finite maxima by the stronger number.

Both packings still face the one-quarter barrier. Testing integral subgraphs separately. No additional desk assignment.

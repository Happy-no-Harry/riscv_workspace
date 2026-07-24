# Loadable Boolean Forest RTL Resource Estimate

Method: each leaf path is one `{valid, tree_id, class_id, mask, value, counter}` rule.
The binary vote field is extended to the existing 3-bit TrackMaker class ID.

| Item | Scheme 1 | Scheme 2 RF |
|---|---:|---:|
| Features | 3 | 33 |
| Trees | 1 | 3 |
| Nodes | 7 | 8,813 |
| Leaf rules | 4 | 4,408 |
| Max care bits/rule | 3 | 12 |
| Average care bits/rule | 2.2500 | 10.7786 |
| Entry bits, no counter | 10 | 72 |
| Rule table KiB, no counter | 0.0049 | 38.7422 |
| Rule table KiB, +3b counter | 0.0063 | 40.3564 |
| Total counted KiB, no counter | 0.3174 | 39.8047 |
| Total counted KiB, double buffer +3b counter | 0.3252 | 81.7754 |
| Full-parallel XOR bits | 12 | 145,464 |
| Full-parallel AND bits | 12 | 145,464 |
| Zero compares | 4 | 4,408 |

## Scheme 2 banked matcher latency

| Parallel rule lanes | Minimum scan cycles |
|---:|---:|
| 32 | 138 |
| 64 | 69 |
| 128 | 35 |
| 256 | 18 |

# Check UP reservation rotation against printed seat categories

Across blocks, the standard deviation of the 2005–10 reservation gap changes from 16.26 to 16.28 percentage points with five corrections and to 16.22 with all readable links.

| Measure | Original | Five checked | All linked |
|---|---:|---:|---:|
| Block SD of reservation gap, 2005 to 2010 (pp) | 16.2615 | 16.2805 | 16.2163 |

Within each block, subtract the 2010 reservation rate for councils open in 2005 from the rate for councils reserved in 2005. The check recalculates the spread from counts. The three runs use the same name matching rule. This descriptive comparison cannot establish how officials assigned seats.

The [UP source audit](https://github.com/in-rolls/local_elections_up/pull/19)
reads the seat column separately from the winner. The five checked changes
are statewide. The broad scenario uses all 98,150 linked rows, changing
119 known flags and filling 745 missing ones. The other rows retain their
original coding. The broad run tests sensitivity because 114 disagreements
still need visual review. Percentages marked pp are percentage points.

## Reproduce the comparison

Run `Rscript --vanilla audits/up_returns/check.R` at the repository root.
It checks the [comparison](comparison.csv) against the aggregate tables
for the [original](results/base), [five checked](results/five) and
[broader](results/all) runs using base R.

The [shared replay](https://github.com/in-rolls/quota_spending_review/tree/2acfc526f05a3773f1fb4e3d8c758fdc008554aa/audits/up_returns) records the source versions, input requirements
and commands for rebuilding the estimates from the study snapshots.

The spread gives equal weight to each block with both groups present and divides the sum of squared deviations by the number of those blocks, as in the published benchmark.

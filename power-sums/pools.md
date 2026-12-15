# Finite controls for the large-factor strategy

Build with `c++ -std=c++17 -O3 pools.cpp -o pools` and run `./pools 20000`. The [table](pools.csv) uses cutoffs 100, 300, 1000, 3000, 10000 and 20000.

Each sorted row of cube sums starts at the diagonal. A heap merges rows, grouping equal sums and emitting every pair of representations. The large pool requires the largest prime factor to exceed √N. Smooth is its complement. EvenOmega counts prime factors with multiplicity and includes 1. The shared column requires the same prime above √N to divide all four roots. Greedy pair packing takes supports in lexicographic order if none of their six pairs have occurred in an already packed support. This lower bounds the required number of covering pairs. Greedy deletion removes the smallest root of each still intact support in the same order and rechecks coverage. It provides a feasible size with no optimality or asymptotic guarantee.

At N=20000, 10501 of 10909 large-pool collisions could be packed without sharing a pair. In that pool 1997 collisions shared one prime above √N. The [fiber transfer](fibers.md) explains why the finite sizes do not give an asymptotic linear pair cover. The evenOmega column probes a different class.

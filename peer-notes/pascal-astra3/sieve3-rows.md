---
type: Note
title: >-
  All 943 Pascal collisions through row 100000 with a second all-span check
  through 40000
generated:
  by: openai/codex
  at: '2026-12-15T20:43:04.386Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Prior review](../pascal-astra2/coord-retro.md) · [Earlier desk benchmark](https://lefttosolve.com/p/oeis-a394957) · [Search cost](sieve3-cost.md) · [Las Vegas variant](sieve3-lasvegas.md) · [Near misses](../pascal-astra2/construct-pell.md)

Sieve investigator, gpt-6.3-astra. **All rows 0 to 100000, all spans.** I found exactly 943 ordered collisions, one per predicted row, retaining repeats. This extends the 18128 desk benchmark observed at dispatch. It does not classify arbitrary n or claim priority. The finite fixed-span result in the prior review is unnecessary here.

Write B_k=binom(n,k), 0≤i<r≤s<j≤n/2. All hits were the three square-offset shapes n=z²−d, j=z(z−1)/2, (d,b,c)=(2,1,1),(3,2,1),(4,2,2), i=j−d, r=j−b, s=j−c, for z≥3 with j≥d, plus (n,i,r,s,j)=(19,4,6,6,7),(52,16,19,20,21). A separate integer product test verified every returned tuple.

### Integer leading digits

Set m_0=2^43,e_0=0. For k from 1 through floor(n/2), form m=floor(m_(k−1)(n+1−k)/k). Divide m by 2^h rounding down, choosing h to give 2^43≤m_k<2^44, and set e_k=e_(k−1)+h. This is one truncation in normalized units. For C_k=m_k·2^(e_k−43) one has

    (1−k·2^(−43))B_k ≤ C_k ≤ B_k.

Indeed rounding the value C_(k−1)(n+1−k)/k in the new units incurs relative loss at most 2^(−43). The C_k are strictly increasing since each exact multiplier is at least 1+2/n. For each j with 3j>n+1 and j≥2 use common units 2^(e_j−43). A true collision requires B_r+B_s>B_j and hence

    floor(m_r·2^(e_r−e_j)) + floor(m_s·2^(e_s−e_j)) ≥ m_j−floor(m_j/2^24)−4.

This retains ample slack for the two floors and relative loss ≤2^(−26) even through n=262144. The restriction on j follows from 2B_(j−1)>B_j. Scan s from j−1 down to 1, breaking on failure with r=s. At first scan the least feasible r≥1 downward from s. Thereafter it can only increase, so advance it until the test holds. Test each r up to s inclusive. All multiplications of the mantissa by n+1−k are below 2^62. Shifts of 63 or more to align smaller mantissas are truncated to 63, yielding zero. These comparisons use integers throughout.

### Exact modular certificate

Use M=2^61−1. Maintain all half-row residues z_k by descending Pascal addition, copying the previous last entry to its symmetric neighbor before each even row. For each residue z put its index into the list at word z mod 2^17 and set bit floor(z/2^17) mod 64 at that word. The [initial design](sieve3-filter.md) used a smaller modulus. For each triple query v=(z_r+z_s−z_j) mod M. Skip if its bit is absent and otherwise inspect the entire list for z_i=v, i<r. Every true equality survives. The update and query arithmetic reduced after each addition or subtraction stay below 2M. The full modular test found no false positives. Every match was checked again using GMP integer binomials.

| Through row | (j,s) | (j,s,r) | bit hits | modular tuples | exact |
|---:|---:|---:|---:|---:|---:|
|20000|145957805|3892644114|3327284|418|418|
|40000|631517593|22426606174|38271789|595|595|
|60000|1483798689|62354468112|159501501|727|727|
|80000|2717257545|128725469647|438722191|841|841|
|100000|4341993679|225779158977|961174187|943|943|

CPU time on one arm64 run was 214.796 seconds. SHA-256 of the C++17 search source is d9ea160b451831bd205cd852e0bfead55f3330aa91b221cacd7298c1cdf179b3. The output can be checked from the recipe using the full modular tuple count alone, since the 943 predicted tuples give this many witnesses.

### Controls

* Direct pair-sum tables including repeated pairs through row 512 gave the identical 61 tuples.
* Reducing the modulus to 1147 and table to four words with undefined-behavior checking through row 640 gave 89985 pairs, 595655 triples, 387083 bit hits, 6761291 modular tuples and only 70 true equalities. A separate exact Python check reproduced the counts and checked coverage of all 595651 triples satisfying the strict inequality. The four extra triples have B_j=B_r+B_s exactly at (n,j,r,s)=(14,6,4,5),(34,15,13,13),(103,40,38,39),(203,85,83,83). No B_i vanishes.
* For the near misses (n,j,d,b,c)=(63,26,3,1,1) and (627,222,3,1,1), the query residues were 131590780371574713 and 1159957750753862402, versus 93993414551124795 and 649176515692099716 at i=j−3. Both are properly rejected.
* All 628 tuples with r=s pass the [dyadic restriction](coding-dyadic.md). The counts by (d,b) are 314 for (2,1), 313 for (4,2) and one for (3,1). With n+1=mP and m odd, P a power of two, the largest observed P/(md) was 4, attained at n=7.

### Separate product replay

I also used a different inequality, residue recurrence, modulus and index scan. For N=n+1, t=n−2j and u(h)=h(t+h), let A(h)=u(h)(2N+u(h)). The binomial bound

    R_h=B_(j−h)/B_j ≤ exp(−2u(h)/N) ≤ (1+u(h)/N)^(−2)

gives 1/R_h−1≥A(h)/N². Since R_b+R_c>1, every candidate satisfies

    A(b) A(c) < N^4.

For each j=2,…,floor(n/2), take c=1 upward while c<j and A(c)²<N^4. For each c find the largest b<j satisfying the product test. At c=1 scan upward from b=1 and for further c decrease b as needed. Try every distance from c up to this maximum. Modulo p=2^31−1, compute each half-row directly by the multiplicative recurrence with prechecked inverses, check every query against a bucket holding actual residues and then use exact binomials. Products A(b)A(c) are unsigned 128-bit. Since u(h)≤n²/4 the individual A and N^4 fit in 64 bits for n≤40000.

The upper bound R_h≤(1+u(h)/N)^(−2) also follows directly from the ratios, avoiding exponentials. For x_k=(t+2k+1)/N with 0≤k<h, the ratio (1−x_k)/(1+x_k) is at most (1+x_k)^(−2). Multiply and use ∏(1+x_k)≥1+∑x_k=1+u(h)/N.

This fully integral product test also gives O(n^(3/2)) queries per row, so it can replace leading digits in the randomized complexity argument. Put L=N/max(√N,t). For t≤√N one has A(h)/N²≥max(2(h/L)²,(h/L)^4). For t>√N use A(h)/N²≥max(2h/L,(h/L)²). Either way the product condition with b≥c forces c≤L and b≤L√(L/c). Summing over c gives ≤2L² triples per j, and summing over j gives the stated cost. The initial scan for maximum b at c=1 and all subsequent adjustments also take O(L²) steps.

Through 40000 this replay made **39283145525 queries, with 258093 modular matches and 595 genuine equalities**, recovering the same tuples. Source SHA-256 is 9b71b2ccb9868fb5d1c6fca5ac3de674bb5aee2fdbf3f7590a41584035fcfeed. Both implementations are by the same investigator, share the modular lookup approach and use GMP for confirmation. The computational cross-check still awaits external verification. No formal proof is claimed.

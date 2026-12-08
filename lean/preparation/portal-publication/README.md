# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Weinstein’s Conjecture 3.3 on Fibonacci Partitions in an Index Interval

## Original statement

    Let $M(a,b)=\{f_a,f_{a+1},\ldots,f_b\}$. For each $i\in\{0,1,2\}$, let $r_i$ be the number of unordered partitions of $n$ into distinct terms of $M(a,b)$ whose number of parts is congruent to $i$ modulo $3$. For every interval and target satisfying the assumptions, prove both assertions.
    
    $$r_i-r_j\le 1\qquad\text{for all }i,j\in\{0,1,2\}.$$
    
    $$(r_0-r_1)(r_0-r_2)(r_1-r_2)=0.$$

## Source or original work

    F. V. Weinstein, On a Theorem of J. Shallit Concerning Fibonacci Partitions, DOI 10.46298/cm.10769. §3, Conjecture 3.3, printed p. 207 (PDF p. 5), with the Fibonacci partition convention in §1, p. 203.

## Definitions and assumptions

    $a,b,n\in\mathbb{Z}$ with $1\le a\le b$ and $n>0$. The Fibonacci terms satisfy $f_1=1$, $f_2=2$, and $f_{k+2}=f_{k+1}+f_k$ for every integer $k\ge 1$.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Closed form for the fourfold centered binomial sum with squared-index Vandermonde weight

## Original statement

    Prove that for every positive integer $n$, the following identity holds.
    
    $$
    \begin{aligned}
    \sum_{i,j,k,\ell=-n}^{n}
      &\binom{2n}{n+i}\binom{2n}{n+j}\binom{2n}{n+k}\binom{2n}{n+\ell}\\
      &{}\cdot\left|(i^2-j^2)(i^2-k^2)(i^2-\ell^2)(j^2-k^2)(j^2-\ell^2)(k^2-\ell^2)\right|\\
      &=96\,n^5(n-1)^3\binom{2n-4}{n-1}\binom{2n}{n}^{3}.
    \end{aligned}
    $$

## Source or original work

    Richard P. Brent, Hideyuki Ohtsuka, Judy-anne H. Osborn, and Helmut Prodinger posed Conjecture 4.1 in Some Binomial Sums Involving Absolute Values, arXiv:1411.1477v1 (2014), §4, p. 9. The binomial convention is in Notation on p. 3. The 2016 Journal of Integer Sequences version (§1) reports the proof by Richard P. Brent, Christian Krattenthaler, and S. Ole Warnaar. Their Discrete analogues of Macdonald–Mehta integrals, arXiv:1601.06536v1, gives the rank-four result in Proposition 1.1, equation (1.8), pp. 3–4, and proves the corresponding summation in §5.3, Proposition 5.3, equation (5.6), pp. 27–28.

## Definitions and assumptions

    Each of $i,j,k,\ell$ ranges independently over the integers in $[-n,n]$, including both endpoints. For integers $a,b$, use $\binom{a}{b}=0$ if $b<0$ or $b>a$, and the usual binomial coefficient otherwise. In particular, when $n=1$, the factor $\binom{2n-4}{n-1}=\binom{-2}{0}$ is zero.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Somer–Křížek conjecture on uniform subsequences of linear recurrences

## Original statement

    For every positive integer $g$ with $\gcd(g,p)=1$ and every nonnegative integer $s$, set $r=E/\gcd(g,E)$. Does each residue class modulo $p^e$ occur exactly $r$ times among the terms $w_{s+ng}$ with $0\le n<p^e r$?

## Source or original work

    Lawrence Somer, Michal Křížek, “Generalization of a Theorem of Vélez on Uniform Distribution in Second-Order Linear Recurrences,” Integers 25 (2025), Article A1. DOI 10.5281/zenodo.14679256. §4, Conjecture 4.2, p. 8.

## Definitions and assumptions

    Let $k\ge 2$ be an integer, let $a_1,\ldots,a_k$ be integers, and let $(w_n)_{n\ge 0}$ be an integer sequence satisfying
    
    $$
    w_{n+k}=\sum_{i=1}^{k}a_iw_{n+k-i}\qquad(n\ge 0).
    $$
    
    Let $p$ be prime and let $e,E$ be positive integers with $\gcd(a_k,p)=1$. Assume that $p^eE$ is the least positive period of $(w_n\bmod p^e)_{n\ge 0}$ and that each residue class modulo $p^e$ occurs exactly $E$ times among $w_0,\ldots,w_{p^eE-1}$.

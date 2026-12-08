# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is 1-Limited Dominating Set NP-complete? Tepeh’s Problem 13

## Original statement

    Let $G$ be a finite simple undirected graph and let $\ell$ be a positive integer. Put the encoding of $(G,\ell)$ in the language $L$ exactly when there exists a set $D\subseteq V(G)$ such that $|D|\le \ell$, every vertex in $V(G)\setminus D$ has a neighbor in $D$, and $|N_G(u)\setminus D|\le 1$ for every $u\in D$. Here $N_G(u)$ is the open neighborhood of $u$.
    
    Is $L$ NP-complete under polynomial-time many-one reductions? This asks whether $L$ belongs to $\mathrm{NP}$ and whether every binary language $A$ in $\mathrm{NP}$ has a total deterministic polynomial-time map $f$ with $x\in A\iff f(x)\in L$ for every binary word $x$.

## Source or original work

    Aleksandra Tepeh, On k-limited domination: complexity and Cartesian products, arXiv:2606.22428v2 (1 October 2026), DOI 10.48550/arXiv.2606.22428. §5, Problem 13, printed and PDF p. 14. The instance format is in §3, Table 1, p. 4, and limited domination is defined in §2, p. 3.

## Definitions and assumptions

    Label the vertices $0,\dots,n-1$. Encode an instance as the concatenation of $1^n0$, the $n^2$ bits of the adjacency matrix in row order, and the usual base-two representation of $\ell$ with leading bit one. The matrix must be symmetric with zero diagonal. All words outside this format are excluded from $L$.
    
    A language is in $\mathrm{NP}$ when membership is equivalent to the existence of a polynomial-length binary certificate accepted by a total deterministic polynomial-time verifier. The verifier reads $(x,w)$ as $1^{|x|}0xw$. Measure computation against the length of the input word. The Lean target uses Mathlib’s deterministic stack Turing machines with finite alphabets on every stack.

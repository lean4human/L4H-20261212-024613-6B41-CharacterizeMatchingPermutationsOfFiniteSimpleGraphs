# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Which permutations are realized by matchings of finite simple graphs?

## Original statement

    Characterize, uniformly for all $n\ge 1$, the permutations $\pi$ for which there is a graph $G$ with $\nu(G)=n$ and
    $$
    m_{\pi(1)}(G)\le m_{\pi(2)}(G)\le\cdots\le m_{\pi(n)}(G).
    $$
    Equal matching counts may appear in either order. Give an explicit criterion on the one-line permutation $(\pi(1),\dots,\pi(n))$ and prove that the criterion is both necessary and sufficient. The Lean goal asks for a uniform computable Boolean criterion and verifies its equivalence to graph realizability for every positive length.
    
    Every realizable permutation is unimodal in the sense of Equation Four of Ball and coauthors. For $p=\pi(n)$, the inverse positions increase on $\{1,\dots,p\}$ and decrease on $\{p,\dots,n\}$. The source also asks whether all $2^{n-1}$ such permutations are realizable. Ball and coauthors answer that part in the negative. In particular, for $n\ge 4$, the decreasing permutation $(n,n-1,\dots,1)$ is excluded by $m_2(G)>m_1(G)$. The full characterization is posed again in Problem Four dot Seven.

## Source or original work

    Problem Two of Alavi, Malde, Schwenk and Erdős in The vertex independence sequence of a graph is not constrained, published in 1987. Ball, Galvin, Hyry and Weingartner restate it as Problem One dot Six on page four of their author manuscript.

## Definitions and assumptions

    Let $n\ge 1$ be an integer and let $\pi$ be any permutation of $[n]=\{1,\dots,n\}$. All graphs are finite, simple and unweighted. A matching is a set of edges with pairwise disjoint endpoints. Write $m_k(G)$ for the number of matchings of exactly $k$ edges, and write $\nu(G)$ for the maximum size of a matching in $G$.

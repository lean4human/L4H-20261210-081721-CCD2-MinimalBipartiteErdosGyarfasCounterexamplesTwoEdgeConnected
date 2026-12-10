# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are minimal bipartite Erdős–Gyárfás counterexamples 2-edge-connected?

## Original statement

    Call a finite, nonempty, simple undirected bipartite graph $G$ a counterexample if every vertex has degree at least $3$ and $G$ has no simple cycle of length $2^k$ for any integer $k\ge 2$.
    
    Is every counterexample that minimizes $(|V(G)|,|E(G)|)$ lexicographically among all such bipartite counterexamples 2-edge-connected?

## Source or original work

    Guillaume Ducoffe and Bogdan Dumitru, Towards a more structured search for Erdős–Gyárfás counter-examples, arXiv:2609.28594v1 (23 September 2026), DOI 10.48550/arXiv.2609.28594. §6, p. 12, the final clause of the sentence beginning “On a different note”. Section 1, p. 1, defines minimality within a graph class.

## Definitions and assumptions

    Minimize the vertex count first and then the edge count among graphs with that vertex count. Here 2-edge-connected means that $G$ is connected and $G-e$ is connected for every $e\in E(G)$.

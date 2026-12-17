# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact Edge Threshold for Two Strongly Independent Edges

## Original statement

    Let $h_2(d)$ be the least integer $m$ such that every graph under consideration with at least $m$ edges has two edges at distance at least two. Two edges meet this distance requirement exactly when their four endpoints are distinct and there is no edge between an endpoint of one and an endpoint of the other. They then induce a pair of disjoint edges.
    
    Let $B(d)$ be given by
    $$
    B(d) =
    \begin{cases}
    \dfrac{5d^2}{4} & \text{if } d \text{ is even},\\[4pt]
    \dfrac{5d^2-2d+1}{4} & \text{if } d \text{ is odd}.
    \end{cases}
    $$
    
    The exact threshold is $h_2(d)=B(d)+1$. Thus $B(d)+1$ edges always force such a pair, and for every $d$ some graph of maximum degree at most $d$ has exactly $B(d)$ edges with no such pair. For $d\ge 2$, the sharpness examples are five-cycle blow-ups. For even $d$, each class has size $d/2$. For odd $d$, two consecutive classes have size $(d+1)/2$ and the other three have size $(d-1)/2$.

## Source or original work

    Erdős and Nešetřil’s two-edge question in Erdős, page 81 (1988), is the distance-two case of Erdős Problems 934. Chung, Gyárfás, Tuza and Trotter give both parity cases in Section 3, Theorem 4 (1990).

## Definitions and assumptions

    Let $d$ be a nonnegative integer, and let $G$ be a finite undirected simple graph of maximum degree at most $d$. The distance between two edges is the minimum graph distance between their endpoints. The distance between vertices in different components is infinite.

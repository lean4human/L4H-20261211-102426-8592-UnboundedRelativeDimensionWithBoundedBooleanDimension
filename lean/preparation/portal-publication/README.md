# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Unbounded relative dimension with bounded Boolean dimension

## Original statement

    Does there exist a family of finite posets $(P_n)_{n\ge 1}$ and a constant $c$ such that
    $$
    \operatorname{bdim}(P_n)<c\quad\text{for every } n\ge 1,
    \qquad
    \lim_{n\to\infty}\operatorname{rdim}(P_n)=+\infty?
    $$
    
    Equivalently, is there a positive integer $c$ such that, for every nonnegative integer $k$, there is a nonempty finite poset $P$ satisfying
    $$
    \operatorname{bdim}(P)<c,\qquad \operatorname{rdim}(P)>k?
    $$
    The Lean target states this affirmative existence assertion.

## Source or original work

    Dominik Dürrschnabel, Jędrzej Hodor, Piotr Micek, Gerd Stumme and William T. Trotter, Relative Dimension of Posets, arXiv:2609.05166v1, September 4, 2026. Section Four, Question Five, page nine.

## Definitions and assumptions

    All posets are finite, as in the source. Write $x<_P y$ for strict comparison in $P$, meaning $x\le_P y$ and $x\ne y$.
    
    **Boolean dimension.** A Boolean realizer of $P$ of size $d$ consists of linear orders $L_1,\ldots,L_d$ on its entire ground set and a single Boolean function $\tau:\{0,1\}^d\to\{0,1\}$. These orders are arbitrary total orders and may disagree with the partial order. For every ordered pair of distinct elements $x,y\in P$, they satisfy
    $$
    x<_P y
    \quad\Longleftrightarrow\quad
    \tau\bigl((\mathbf{1}_{x<_{L_i}y})_{i=1}^d\bigr)=1.
    $$
    Here the indicator is one exactly when the indicated comparison holds. The Boolean dimension $\operatorname{bdim}(P)$ is the least size of such a realizer.
    
    **Relative dimension.** A partial linear extension $M_i$ is a linear extension of the subposet induced by a subset $S_i\subseteq P$. A finite family $\mathcal M=\{M_1,\ldots,M_t\}$ is a local realizer if for every $x,y\in P$ there is some $i$ with $x,y\in S_i$, including when $x=y$, and
    $$
    x\le_P y
    \quad\Longleftrightarrow\quad
    \forall i\in\{1,\ldots,t\},\ 
    (x,y\in S_i\ \Longrightarrow\ x\le_{M_i}y).
    $$
    Thus every incomparable pair occurs in both possible orders, and every partial linear extension respects the comparisons on its domain. The relative dimension is zero for the empty poset. For nonempty $P$ it is the minimum relative frequency over all local realizers:
    $$
    \operatorname{rdim}(P)=
    \min_{\mathcal M\text{ a local realizer of }P}
    \frac{\sum_{i=1}^t |S_i|}{|P|}.
    $$
    Consequently $\operatorname{rdim}(P)>k$ for nonempty $P$ is equivalent to the strict cost inequality $\sum_{i=1}^t |S_i|>k|P|$ for every local realizer.

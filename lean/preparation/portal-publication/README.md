# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Shao–Zhao’s recurrence for the total number of Italian dominating functions on cycles

## Original statement

    Let $a(n)=\sum_k d_I(C_n,k)$ be the number of Italian dominating functions on the labelled cycle $C_n$, summed over all weights. Shao and Zhao ask for a complete linear recurrence via a transfer matrix. Show that for every integer $n\ge 3$,
    
    \[a(n+5)=2a(n+4)+2a(n+3)+a(n+2)-a(n+1)-a(n).\]
    
    The recurrence is initialized by
    
    \[(a(3),a(4),a(5),a(6),a(7))=(23,60,167,467,1297).\]

## Source or original work

    Pingping Shao and Chengye Zhao, Counting Weight-k Italian Dominating Sets on Trees and Cycles, arXiv:2610.00108v1 (2026), DOI 10.48550/arXiv.2610.00108. §9, Conclusion, second future-work bullet, p. 29. Deriving a complete linear recurrence for the total count using the transfer matrix formulation. Definitions 1.1–1.2 (p. 2), §2.1 and Definition 2.1 (p. 5), and §6.1 (p. 18) give the counting conventions. §8.5, item 8 (p. 28), reports the initial counts.

## Definitions and assumptions

    For $n\ge 3$, the vertices of $C_n$ are $0,\ldots,n-1$, with edges between consecutive vertices modulo $n$. An Italian dominating function $f$ assigns each vertex a value in $\{0,1,2\}$. If $f(i)=0$, then $f(i-1)+f(i+1)\ge 2$, with indices read modulo $n$. The weight is $\sum_i f(i)$, and $d_I(C_n,k)$ counts the functions of weight $k$. Each function on the fixed vertex set is counted individually. The counts are natural numbers and the subtractions in the recurrence are in $\mathbb Z$.

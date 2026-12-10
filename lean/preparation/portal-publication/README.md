# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s modulo 8 conjecture for the logarithmic coefficients of OEIS A396846

## Original statement

    Let $a(n)$ be the integer sequence OEIS A396846 determined by the formal generating equation
    
    $$
    \sum_{n\ge 1}\frac{a(n)}{n}x^n
    =\log\!\left(1+x+\sum_{n\ge 2}\frac{4n}{4n^2-1}\,a(n)x^n\right).
    $$
    
    Prove that the residues of $a(n)$ modulo $8$ repeat in the order $1,7,5,7$ starting at $n=1$. In other words, for every $n\ge 1$,
    
    $$
    a(n)\equiv
    \begin{cases}
    1 & \text{if } n\equiv 1\pmod{4},\\
    7 & \text{if } n\equiv 2\pmod{4},\\
    5 & \text{if } n\equiv 3\pmod{4},\\
    7 & \text{if } n\equiv 0\pmod{4}
    \end{cases}
    \pmod{8}.
    $$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A396846 (entry dated 24 June 2026). OEIS A396846, COMMENTS, second conjecture (“Conjecture: a(n) == [1,7,5,7] repeating (mod 8) for n >= 1.”). The defining series is in NAME and FORMULA (1). [A396846, COMMENTS](https://oeis.org/A396846#:~:text=Conjecture%3A%20a%28n%29%20%3D%3D%20%5B1%2C7%2C5%2C7%5D%20repeating%20%28mod%208%29%20for%20n%20%3E%3D%201.)

## Definitions and assumptions

    The series are formal over $\mathbb{Q}$. The sequence starts at index $1$ and $a(1)=1$. In Lean, $H$ denotes the argument of the formal logarithm and $B(x)=\sum_{n\ge 1}a(n)x^n$. The target uses the equivalent identity $BH=xH^\prime$ with the displayed coefficients of $H$ and sets $a(0)=0$. It asserts that an integer-coefficient solution exists and that every normalized rational solution has the stated residues, by identifying each positive-index coefficient with an integer.

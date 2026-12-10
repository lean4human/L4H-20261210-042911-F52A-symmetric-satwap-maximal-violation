# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hsu et al.’s maximal-violation conjecture for symmetric Salavrakos–Augusiak–Tura–Wittek–Acín–Pironio inequalities

## Original statement

    Let $d\ge 2$ be an integer. Each party has local space $\mathbb{C}^d$ and uses the same projective measurements from Eq. (26), with settings $0,1$ and outcomes $a\in\{0,\ldots,d-1\}$.
    
    $$
    M_{a|0}=|a\rangle\langle a|,\qquad M_{a|1}=U|a\rangle\langle a|U^\dagger,\qquad
    U=TW,\qquad T=\operatorname{diag}(-1,1,\ldots,1),\qquad
    W_{ij}=\frac{1}{d\sin((i-j-\tfrac12)\pi/d)}.
    $$
    
    For $\psi\in\mathbb{C}^d\otimes\mathbb{C}^d$ and $\omega^t=\exp(2\pi i t/d)$ for real $t$, define the Born probabilities and the negative-power correlators by
    
    $$
    P_\psi(a,b|x,y)=\langle\psi|(M_{a|x}\otimes M_{b|y})|\psi\rangle,\qquad
    C_{xy}^{(k)}=\sum_{a,b=0}^{d-1}\omega^{-k(a+b)}P_\psi(a,b|x,y).
    $$
    
    The symmetric SATWAP expression in Eq. (29) is
    
    $$
    \widetilde I_d(\psi)=\sum_{k=1}^{d-1}\Big[
    \omega^{-2k}\big(a_k C_{00}^{(k)}+\overline{a_k}C_{01}^{(k)}+\overline{a_k}C_{10}^{(k)}\big)
    +\omega^{-3k}a_k C_{11}^{(k)}\Big],\qquad
    a_k=\frac{1-i}{2}\omega^{k/4}.
    $$
    
    Prove that for every such $d$ there exists a pure state vector $\psi\in\mathbb{C}^d\otimes\mathbb{C}^d$ that simultaneously satisfies
    
    $$
    \|\psi\|=1,\qquad S\psi=\psi,\qquad
    \operatorname{Tr}_B(|\psi\rangle\langle\psi|)=I_d/d,\qquad
    \widetilde I_d(\psi)=2(d-1).
    $$
    
    Here $S$ exchanges the tensor factors and $I_d$ is the identity operator on $\mathbb{C}^d$.

## Source or original work

    H.-Y. Hsu, G. N. M. Tabia, K.-S. Chen, M.-E. Liu, T. Vértesi, N. Brunner and Y.-C. Liang, Trading symmetry for Hilbert-space dimension in Bell-inequality violation, arXiv:2601.02893v4, Quantum Science and Technology 11(3), 035003 (2026), DOI 10.1088/2058-9565/ae6bb1. §IV.B, p. 6, Eqs. (26a)–(26b), (28) and (29), and p. 7, opening paragraph following Eq. (29), ending “Moreover, we conjecture that this holds true for any higher d as well.” Printed and PDF pagination coincide.

## Definitions and assumptions

    The local dimension and the number of outcomes are both $d$. In the formulas above, the settings $0,1$ agree with Eq. (26) and correspond respectively to labels $1,2$ in Eq. (29). All matrix indices are zero-based.

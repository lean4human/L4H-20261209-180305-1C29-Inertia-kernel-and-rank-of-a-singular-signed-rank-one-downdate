# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Inertia, kernel and rank of a singular signed rank-one downdate

## Original statement

    For a real symmetric matrix $B$ let $\operatorname{In}(B)=(n_+(B),n_-(B),n_0(B))$ count its positive, negative and zero eigenvalues with multiplicity. Let $A\in\mathbb R^{n\times n}$ be symmetric (possibly singular) and $x\in\mathbb R^n$ with $\Delta=x^TAx\ne0$. Put $w=Ax$ and $M=A-ww^T/\Delta$. If $\Delta>0$ then $\operatorname{In}(M)=(n_+(A)-1,n_-(A),n_0(A)+1)$; if $\Delta<0$ then $\operatorname{In}(M)=(n_+(A),n_-(A)-1,n_0(A)+1)$. Moreover $\ker M=\ker A\oplus\operatorname{span}\{x\}$ (the sum is direct) and $\operatorname{rank}M=\operatorname{rank}A-1$.

## Source or original work

    Mathesis: mathoverflow-513954-singular-diagonal-downdate-inertia, version 2.
    Original manuscript: https://github.com/mathesis-papers/10.5281-zenodo.23920597-mathoverflow-513954-revision-2-singular-signed-downdates-fixed-coordinates/blob/37fbe2fc381bf085835c3912c70707e014820152/versions/v2/manuscript/note.tex
    Statement location: quote_1: bytes 3995..4404 sha256 30a3231abbfe2bb980623f01340a91ba39ae23b8a662d8b179870b1cae3002fe; quote_2: bytes 3334..3444 sha256 40125b6e1e56d1800dc0be123fe3a5911768c6148803367f36e5bf31b0dbf0c9
    Mathesis target: mathesis-papers/10.5281-zenodo.23920597-mathoverflow-513954-revision-2-singular-signed-downdates-fixed-coordinates/direct-5b29b5d7896ca6c2d4ca64df
    Source SHA-256: d6ceefc46d435c0270147fc992176bab74720ec42ef91f5056ff242f7132bc89
    Target SHA-256: cfad97c75c55648924275b7539b95e8181c8474abf27d23d8913817c6adeb86d
    Public package SHA-256: 5c4b567ae85288357e51356875e010f2e51770c0e73f047f8f1b800677cc9063

## Definitions and assumptions

    definitions: For a real symmetric matrix $B$, $\operatorname{In}(B)=(n_+(B),n_-(B),n_0(B))$ are the numbers of positive, negative and zero eigenvalues counted with multiplicity. $\Delta=x^TAx$, $w=Ax$, $M=A-ww^T/\Delta$. $\ker$ is the null space of the matrix acting on $\mathbb R^n$, $\operatorname{rank}$ the usual matrix rank.
    
    domains: $n\in\mathbb N$; $A\in\mathbb R^{n\times n}$; $x\in\mathbb R^n$.
    
    quantifiers: For all $n$, all symmetric $A$ and all $x$ with $x^TAx\ne0$: the inertia formula, kernel decomposition and rank identity hold.
    
    assumptions: $A$ real symmetric (possibly singular); $\Delta=x^TAx\ne0$.
    
    boundaries: $\Delta=0$ excluded. Singular $A$ is explicitly included (no inverse of $A$ is used). $n\ge1$ is forced by $\Delta\ne0$. The formula implies $n_+(A)\ge1$ (resp. $n_-(A)\ge1$); it is stated additively to avoid truncated subtraction.
    
    nonvacuity: Source example: $D=\operatorname{diag}(-2,0,3)$, $x=(1,0,0)^T$ gives $\Delta=-2$ and $M=\operatorname{diag}(0,0,3)$.
    
    prerequisites: Sylvester's law of inertia (congruence invariance of inertia, including degenerate forms); direct-sum additivity of inertia; rank-nullity.

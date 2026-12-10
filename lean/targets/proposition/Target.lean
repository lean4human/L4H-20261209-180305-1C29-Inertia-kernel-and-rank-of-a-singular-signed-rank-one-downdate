import Mathlib

-- Inertia counts (note.tex: "For a real symmetric matrix $B$, write $\In(B)=(n_+(B),n_-(B),n_0(B))$
-- for the positive, negative and zero eigenvalue counts, including multiplicity").
-- Eigenvalues of a real symmetric (= Hermitian over ℝ) matrix, counted with multiplicity.
noncomputable def inertiaPos {m : ℕ} (B : Matrix (Fin m) (Fin m) ℝ) : ℕ :=
  if h : B.IsHermitian then (Finset.univ.filter fun i => 0 < h.eigenvalues i).card else 0

noncomputable def inertiaNeg {m : ℕ} (B : Matrix (Fin m) (Fin m) ℝ) : ℕ :=
  if h : B.IsHermitian then (Finset.univ.filter fun i => h.eigenvalues i < 0).card else 0

noncomputable def inertiaZero {m : ℕ} (B : Matrix (Fin m) (Fin m) ℝ) : ℕ :=
  if h : B.IsHermitian then (Finset.univ.filter fun i => h.eigenvalues i = 0).card else 0

-- Theorem 1 (thm:matrix): Δ = xᵀAx, w = Ax, M = A - w wᵀ/Δ.
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ) (x : Fin n → ℝ),
    A.IsSymm →
    dotProduct x (A.mulVec x) ≠ 0 →
    let Δ : ℝ := dotProduct x (A.mulVec x)
    let w : Fin n → ℝ := A.mulVec x
    let M : Matrix (Fin n) (Fin n) ℝ := A - (1 / Δ) • Matrix.vecMulVec w w
    ((0 < Δ →
        inertiaPos M + 1 = inertiaPos A ∧ inertiaNeg M = inertiaNeg A ∧
          inertiaZero M = inertiaZero A + 1) ∧
      (Δ < 0 →
        inertiaPos M = inertiaPos A ∧ inertiaNeg M + 1 = inertiaNeg A ∧
          inertiaZero M = inertiaZero A + 1)) ∧
    LinearMap.ker (Matrix.toLin' M) = LinearMap.ker (Matrix.toLin' A) ⊔ (ℝ ∙ x) ∧
    Disjoint (LinearMap.ker (Matrix.toLin' A)) (ℝ ∙ x) ∧
    M.rank + 1 = A.rank

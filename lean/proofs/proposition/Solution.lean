-- trureturing-ref: 53189d532e68ad33a8abef2d578c4a86d452d0b6
import Target
import D5.S3.QuadraticForms.StructuredRankOneInertia

open Matrix RHLinalg
open D5.S3.QuadraticForms.StructuredRankOneInertia

private theorem rank_of_downdate {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ)
    (hA : A.IsHermitian) (x : Fin n → ℝ) (hp : pivot A x ≠ 0) :
    (downdate A x).rank + 1 = A.rank := by
  have hn := nullity_downdate A hA x hp
  have hA' := A.mulVecLin.finrank_range_add_finrank_ker
  have hM' := (downdate A x).mulVecLin.finrank_range_add_finrank_ker
  change A.rank + Module.finrank ℝ (LinearMap.ker A.mulVecLin) = _ at hA'
  change (downdate A x).rank +
    Module.finrank ℝ (LinearMap.ker (downdate A x).mulVecLin) = _ at hM'
  omega

theorem wishpool_solution : wishpool_target_prop := by
  intro n A x hSymm hp
  have hA : A.IsHermitian := isHermitian_iff_isSymm.mpr hSymm
  obtain ⟨hM, hpos, hneg⟩ := inertia_downdate A hA x hp
  have hs := kernel_split A hA x hp
  have hr := rank_of_downdate A hA x hp
  dsimp only
  simp only [one_div]
  change ((_ → inertiaPos (downdate A x) + 1 = inertiaPos A ∧
      inertiaNeg (downdate A x) = inertiaNeg A ∧ inertiaZero (downdate A x) = inertiaZero A + 1) ∧
    (_ → inertiaPos (downdate A x) = inertiaPos A ∧ inertiaNeg (downdate A x) + 1 = inertiaNeg A ∧
      inertiaZero (downdate A x) = inertiaZero A + 1)) ∧ _
  simp only [inertiaPos, inertiaNeg, inertiaZero, dite_eq_left hA, dite_eq_left hM]
  refine ⟨⟨?_, ?_⟩, hs.1, hs.2, hr⟩
  · intro h
    obtain ⟨h₁, h₂, h₃⟩ := hpos h
    exact ⟨h₁.symm, h₂, h₃⟩
  · intro h
    obtain ⟨h₁, h₂, h₃⟩ := hneg h
    exact ⟨h₁, h₂.symm, h₃⟩

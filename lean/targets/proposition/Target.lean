import Mathlib

open Matrix
open scoped BigOperators ComplexOrder

abbrev BaioFixedMarginal.JointMatrix := Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ

/-- The ordered diagonal marginal in Eq. (24). -/
noncomputable def BaioFixedMarginal.orderedMarginal (x₁ x₂ : ℝ) : Matrix (Fin 3) (Fin 3) ℂ :=
  diagonal ![((1 - x₁ - x₂ : ℝ) : ℂ), (x₁ : ℂ), (x₂ : ℂ)]

/-- The candidate of Eq. (27), with entries as in Eq. (30). -/
noncomputable def BaioFixedMarginal.candidate (l₁ l₂ m₁ m₂ : ℝ) :
    BaioFixedMarginal.JointMatrix :=
  let φ : Fin 3 × Fin 3 → ℂ := Function.uncurry
    ![![(Real.sqrt (1 - l₁ - l₂) : ℂ), 0, 0],
      ![0, (Real.sqrt m₁ : ℂ), 0], ![0, 0, (Real.sqrt m₂ : ℂ)]]
  vecMulVec φ (star φ) + diagonal (Function.uncurry
    ![![0, 0, 0], ![((l₁ - m₁ : ℝ) : ℂ), 0, 0], ![((l₂ - m₂ : ℝ) : ℂ), 0, 0]])

def BaioFixedMarginal.IsDensity (R : BaioFixedMarginal.JointMatrix) : Prop :=
  R.PosSemidef ∧ R.trace = 1

/-- The state on A, obtained by tracing out B. -/
noncomputable def BaioFixedMarginal.partialTraceRight (R : BaioFixedMarginal.JointMatrix) :
    Matrix (Fin 3) (Fin 3) ℂ :=
  fun a c => ∑ b, R (a, b) (c, b)

/-- The state on B, obtained by tracing out A. -/
noncomputable def BaioFixedMarginal.partialTraceLeft (R : BaioFixedMarginal.JointMatrix) :
    Matrix (Fin 3) (Fin 3) ℂ :=
  fun b d => ∑ a, R (a, b) (a, d)

/-- Partial transposition on the second tensor factor. -/
def BaioFixedMarginal.partialTranspose (R : BaioFixedMarginal.JointMatrix) :
    BaioFixedMarginal.JointMatrix :=
  fun p q => R (p.1, q.2) (q.1, p.2)

/-- The trace norm is the trace of the positive square root of `Aᴴ * A`. -/
noncomputable def BaioFixedMarginal.traceNorm {m n R : Type*}
    [Fintype m] [Fintype n] [RCLike R] (A : Matrix m n R) : ℝ :=
  open Classical MatrixOrder in
  RCLike.re (CFC.sqrt (Aᴴ * A)).trace

/-- Negativity as defined in Eq. (4). -/
noncomputable def BaioFixedMarginal.negativity (R : BaioFixedMarginal.JointMatrix) : ℝ :=
  (BaioFixedMarginal.traceNorm (BaioFixedMarginal.partialTranspose R) - 1) / 2

/-- The fixed-marginal maximizing conjecture restricted to the region of Eq. (27). -/
def wishpool_target_prop : Prop :=
  ∀ (l₁ l₂ m₁ m₂ : ℝ),
    l₂ ≤ l₁ → l₁ ≤ 1 - l₁ - l₂ → 0 ≤ l₂ →
    m₂ ≤ m₁ → m₁ ≤ 1 - m₁ - m₂ → 0 ≤ m₂ →
    m₁ + m₂ ≤ l₁ + l₂ → m₁ < l₁ → m₂ < l₂ →
    ∀ R : BaioFixedMarginal.JointMatrix,
      BaioFixedMarginal.IsDensity R →
      BaioFixedMarginal.partialTraceRight R = BaioFixedMarginal.orderedMarginal l₁ l₂ →
      BaioFixedMarginal.partialTraceLeft R = BaioFixedMarginal.orderedMarginal m₁ m₂ →
      BaioFixedMarginal.negativity R ≤
        BaioFixedMarginal.negativity (BaioFixedMarginal.candidate l₁ l₂ m₁ m₂)

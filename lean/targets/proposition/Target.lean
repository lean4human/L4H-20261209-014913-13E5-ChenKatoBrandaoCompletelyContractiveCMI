import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Analysis.Matrix.Order
import Mathlib.LinearAlgebra.Matrix.Kronecker

open Matrix
open scoped BigOperators ComplexOrder Kronecker MatrixOrder

/-- The whole-input-space correctable algebra of a Kraus family, as in (22). -/
def ChenKatoBrandao.Correctable {ι a b : Type*} [Fintype a] [DecidableEq a] [Fintype b]
    (K : ι → Matrix b a ℂ) : Subalgebra ℂ (Matrix a a ℂ) :=
  Algebra.adjoin ℂ {O | ∀ i j, Commute O ((K i)ᴴ * K j)}

/-- Positive semidefinite matrices of unit trace. -/
def ChenKatoBrandao.DensityState (a : Type*) [Fintype a] [DecidableEq a] :=
  {ρ : CStarMatrix a a ℂ // 0 ≤ ρ ∧ Matrix.trace ρ = 1}

def ChenKatoBrandao.traceLeft {a b : Type*} [Fintype a]
    (M : Matrix (a × b) (a × b) ℂ) : Matrix b b ℂ :=
  fun i j => ∑ k, M (k, i) (k, j)

def ChenKatoBrandao.traceRight {a b : Type*} [Fintype b]
    (M : Matrix (a × b) (a × b) ℂ) : Matrix a a ℂ :=
  fun i j => ∑ k, M (i, k) (j, k)

/-- Von Neumann entropy in nats on Hermitian density matrices. -/
noncomputable def ChenKatoBrandao.entropy {a : Type*} [Fintype a] [DecidableEq a]
    (M : Matrix a a ℂ) : ℝ :=
  if h : M.IsHermitian then ∑ i, Real.negMulLog (h.eigenvalues i) else 0

/-- Entropy conditional mutual information, as in (1). -/
noncomputable def ChenKatoBrandao.cmi {A B C : Type*}
    [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]
    [Fintype C] [DecidableEq C] (M : Matrix ((A × B) × C) ((A × B) × C) ℂ) : ℝ :=
  let assoc : A × (B × C) → (A × B) × C := fun x => ((x.1, x.2.1), x.2.2)
  let BC := ChenKatoBrandao.traceLeft (M.submatrix assoc assoc)
  ChenKatoBrandao.entropy (ChenKatoBrandao.traceRight M) +
    ChenKatoBrandao.entropy BC -
    ChenKatoBrandao.entropy (ChenKatoBrandao.traceRight BC) -
    ChenKatoBrandao.entropy M

/-- Chen–Kato–Brandão, Conjecture III.1, equation (45). -/
def wishpool_target_prop : Prop :=
  ∀ (n n' : ℕ) (ι : Type) [Fintype ι] (K : ι → Matrix (Fin n') (Fin n) ℂ),
    (∑ i, (K i)ᴴ * K i) = 1 →
    ChenKatoBrandao.Correctable K = ⊥ →
    ∃ η : ℝ, η < 1 ∧ ∀ (dA dB : ℕ),
      ∀ ρ : ChenKatoBrandao.DensityState ((Fin dA × Fin dB) × Fin n),
        let M := CStarMatrix.ofMatrix.symm ρ.1
        let L i := (1 : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ) ⊗ₖ K i
        ChenKatoBrandao.cmi (∑ i, L i * M * (L i)ᴴ) ≤ η * ChenKatoBrandao.cmi M

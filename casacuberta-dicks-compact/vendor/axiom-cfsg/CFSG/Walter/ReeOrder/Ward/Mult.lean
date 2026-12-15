/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/Ward/Mult.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.CharacterTheory.BlockSectionOrthogonality.Characters
public import CFSG.CharacterTheory.Blocks.Defs
public import CFSG.CharacterTheory.Blocks.InnerProduct
public import CFSG.CharacterTheory.Blocks.IrreducibleCharacterBasis
public import CFSG.CharacterTheory.Blocks.VirtualCharacterRing
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.CharacterTransport
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.LocalCoefficientRing
public import CFSG.CharacterTheory.DirectProductCharacters
public import CFSG.CharacterTheory.PSL2Table.Basic
public import CFSG.CharacterTheory.PSL2Table.Complete
public import CFSG.CharacterTheory.PSL2Table.DirectProduct
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.Walter.ReeOrder.Ward.Sections
public import CFSG.Walter.ReeOrder.Ward.Setup
public import Mathlib
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical

namespace CFSG.Walter.Ward

open CFSG.SmallDefect CFSG.BlockSectionOrthogonality.Helpers CFSG.DirectProduct
open CFSG.PSL2Table

namespace WardSetup

variable {G : Type} [Group G] [Fintype G] {L : Type} [Group L] [Fintype L] {q : ℕ} {e : ℤ}
  {IV : Bool} (S : WardSetup G L q e IV)

theorem ι_injective : Function.Injective S.ι := by
  rintro ⟨u, w⟩ ⟨u', w'⟩ h
  rw [ι_apply, ι_apply] at h
  rcases S.Z_cases u with rfl | rfl <;> rcases S.Z_cases u' with rfl | rfl
  · simp only [OneMemClass.coe_one, one_mul] at h
    rw [S.κ_inj h]
  · simp only [OneMemClass.coe_one, one_mul, Jz] at h
    exact absurd h.symm (S.J_mul_ne w' w)
  · simp only [OneMemClass.coe_one, one_mul, Jz] at h
    exact absurd h (S.J_mul_ne w w')
  · simp only [Jz, mul_right_inj] at h
    rw [S.κ_inj h]

theorem ι_mem (p : Subgroup.zpowers S.J × L) :
    S.ι p ∈ Subgroup.centralizer ({S.J} : Set G) := by
  rw [S.mem_centralizer_iff]
  rcases S.Z_cases p.1 with h | h
  · exact ⟨p.2, Or.inl (by rw [show p = (p.1, p.2) from rfl, h, ι_apply]; simp)⟩
  · exact ⟨p.2, Or.inr (by rw [show p = (p.1, p.2) from rfl, h, ι_apply]; rfl)⟩

@[expose] noncomputable def ιC : Subgroup.zpowers S.J × L →* Subgroup.centralizer ({S.J} : Set G) :=
  S.ι.codRestrict _ S.ι_mem

theorem ιC_bijective : Function.Bijective S.ιC := by
  refine ⟨fun a b h => S.ι_injective (congrArg Subtype.val h), ?_⟩
  rintro ⟨g, hg⟩
  obtain ⟨y, rfl | rfl⟩ := (S.mem_centralizer_iff g).mp hg
  · exact ⟨(1, y), Subtype.ext (by simp [ιC, ι_apply])⟩
  · exact ⟨(S.Jz, y), Subtype.ext (by simp [ιC, ι_apply, Jz])⟩

@[expose] noncomputable def eC : Subgroup.zpowers S.J × L ≃* Subgroup.centralizer ({S.J} : Set G) :=
  MulEquiv.ofBijective S.ιC S.ιC_bijective

theorem eC_apply (p : Subgroup.zpowers S.J × L) : (S.eC p : G) = S.ι p := rfl

theorem eC_symm_κ (y : L) :
    S.eC.symm ⟨S.κ y, S.κ_mem_centralizer y⟩ = (1, y) := by
  rw [MulEquiv.symm_apply_eq]
  apply Subtype.ext
  rw [eC_apply, ι_apply]
  simp

theorem eC_symm_Jκ (y : L) (h : S.J * S.κ y ∈ Subgroup.centralizer ({S.J} : Set G)) :
    S.eC.symm ⟨S.J * S.κ y, h⟩ = (S.Jz, y) := by
  rw [MulEquiv.symm_apply_eq]
  apply Subtype.ext
  rw [eC_apply, ι_apply]
  rfl

@[expose] noncomputable def ψ (ε : Subgroup.zpowers S.J → ℂ) (θ : L → ℂ) :
    Subgroup.centralizer ({S.J} : Set G) → ℂ :=
  outerProductCharacter ε θ ∘ S.eC.symm

theorem ψ_mem {ε : Subgroup.zpowers S.J → ℂ} (hε : ε ∈ BlocksIrr (Subgroup.zpowers S.J))
    {θ : L → ℂ} (hθ : θ ∈ BlocksIrr L) :
    S.ψ ε θ ∈ BlocksIrr (Subgroup.centralizer ({S.J} : Set G)) :=
  CFSG.BrauerThirdMainTheorem.Helpers.irr_comp_equiv S.eC.symm
    (outerProductCharacter_mem_blocksIrr hε hθ)

theorem ψ_one_mem {θ : L → ℂ} (hθ : θ ∈ BlocksIrr L) :
    S.ψ 1 θ ∈ BlocksIrr (Subgroup.centralizer ({S.J} : Set G)) :=
  S.ψ_mem (one_mem_blocksIrr _) hθ

theorem ψ_sgn_mem {θ : L → ℂ} (hθ : θ ∈ BlocksIrr L) :
    S.ψ (signChar _) θ ∈ BlocksIrr (Subgroup.centralizer ({S.J} : Set G)) :=
  S.ψ_mem (signChar_mem_blocksIrr S.card_Z) hθ

theorem ψ_κ (ε : Subgroup.zpowers S.J → ℂ) (hε : ε 1 = 1) (θ : L → ℂ) (y : L) :
    S.ψ ε θ ⟨S.κ y, S.κ_mem_centralizer y⟩ = θ y := by
  simp [ψ, S.eC_symm_κ, outerProductCharacter_apply, hε]

theorem ψ_Jκ (ε : Subgroup.zpowers S.J → ℂ) (θ : L → ℂ) (y : L)
    (h : S.J * S.κ y ∈ Subgroup.centralizer ({S.J} : Set G)) :
    S.ψ ε θ ⟨S.J * S.κ y, h⟩ = ε S.Jz * θ y := by
  simp [ψ, S.eC_symm_Jκ y h, outerProductCharacter_apply]

theorem inner_eC (f g : Subgroup.centralizer ({S.J} : Set G) → ℂ) :
    BlocksInnerProduct f g = BlocksInnerProduct (f ∘ S.eC) (g ∘ S.eC) := by
  unfold BlocksInnerProduct
  rw [Nat.card_congr S.eC.toEquiv]
  congr 1
  exact (Fintype.sum_equiv S.eC.toEquiv _ _ (fun _ => rfl)).symm

@[expose] def res (χ : G → ℂ) : Subgroup.centralizer ({S.J} : Set G) → ℂ := fun h => χ h

theorem inner_res_ψ (χ : G → ℂ) (ε : Subgroup.zpowers S.J → ℂ) (hε : ε 1 = 1) (θ : L → ℂ) :
    BlocksInnerProduct (S.res χ) (S.ψ ε θ) =
      (BlocksInnerProduct (S.τ χ) θ + starRingEnd ℂ (ε S.Jz) * BlocksInnerProduct (S.σ χ) θ) /
        2 := by
  rw [S.inner_eC]
  have h1 : S.res χ ∘ S.eC = χ ∘ S.ι := by
    funext p
    rfl
  have h2 : S.ψ ε θ ∘ S.eC = outerProductCharacter ε θ := by
    funext p
    simp [ψ]
  rw [h1, h2, S.inner_ι χ ε hε θ]

@[expose] noncomputable def ma (χ : G → ℂ) (θ : L → ℂ) : ℕ :=
  if h : χ ∈ BlocksIrr G ∧ θ ∈ BlocksIrr L then Classical.choose (S.mult h.1 h.2) else 0

@[expose] noncomputable def mb (χ : G → ℂ) (θ : L → ℂ) : ℕ :=
  if h : χ ∈ BlocksIrr G ∧ θ ∈ BlocksIrr L then
    Classical.choose (Classical.choose_spec (S.mult h.1 h.2)) else 0

theorem ma_mb_spec {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) {θ : L → ℂ} (hθ : θ ∈ BlocksIrr L) :
    BlocksInnerProduct (S.τ χ) θ = (S.ma χ θ : ℂ) + S.mb χ θ ∧
      BlocksInnerProduct (S.σ χ) θ = (S.ma χ θ : ℂ) - S.mb χ θ := by
  have h : χ ∈ BlocksIrr G ∧ θ ∈ BlocksIrr L := ⟨hχ, hθ⟩
  simp only [ma, mb, h, and_self, ↓reduceDIte]
  exact Classical.choose_spec (Classical.choose_spec (S.mult hχ hθ))

@[expose] noncomputable def M (χ : G → ℂ) (θ : L → ℂ) : ℤ := (S.ma χ θ : ℤ) - S.mb χ θ

@[expose] noncomputable def Ar (χ : G → ℂ) (θ : L → ℂ) : ℤ := (S.ma χ θ : ℤ) + S.mb χ θ

theorem inner_σ {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) {θ : L → ℂ} (hθ : θ ∈ BlocksIrr L) :
    BlocksInnerProduct (S.σ χ) θ = S.M χ θ := by
  rw [(S.ma_mb_spec hχ hθ).2, M]
  push_cast
  ring

theorem inner_τ {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) {θ : L → ℂ} (hθ : θ ∈ BlocksIrr L) :
    BlocksInnerProduct (S.τ χ) θ = S.Ar χ θ := by
  rw [(S.ma_mb_spec hχ hθ).1, Ar]
  push_cast
  ring

theorem inner_res_ψ_one {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) {θ : L → ℂ} (hθ : θ ∈ BlocksIrr L) :
    BlocksInnerProduct (S.res χ) (S.ψ 1 θ) = S.ma χ θ := by
  rw [S.inner_res_ψ χ 1 rfl θ, (S.ma_mb_spec hχ hθ).1, (S.ma_mb_spec hχ hθ).2]
  simp only [Pi.one_apply, map_one, one_mul]
  ring

theorem inner_res_ψ_sgn {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) {θ : L → ℂ} (hθ : θ ∈ BlocksIrr L) :
    BlocksInnerProduct (S.res χ) (S.ψ (signChar _) θ) = S.mb χ θ := by
  rw [S.inner_res_ψ χ _ (by simp [signChar]) θ, S.signChar_Jz, (S.ma_mb_spec hχ hθ).1,
    (S.ma_mb_spec hχ hθ).2]
  simp only [map_neg, map_one, neg_mul, one_mul]
  ring

theorem σ_expand {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) (y : L) :
    S.σ χ y = ∑ θ ∈ (irreducibles_finite L).toFinset, (S.M χ θ : ℂ) * θ y := by
  have h := congrFun ((irreducible_character_basis L).2.2.2 (S.σ χ)
    (S.σ_class (blocksVChar_isClassFunction (AddSubgroup.subset_closure hχ)))) y
  rw [Finset.sum_apply] at h
  rw [h]
  refine Finset.sum_congr rfl fun θ hθ => ?_
  rw [Set.Finite.mem_toFinset] at hθ
  rw [Pi.smul_apply, smul_eq_mul, S.inner_σ hχ hθ]

theorem τ_expand {χ : G → ℂ} (hχ : χ ∈ BlocksIrr G) (y : L) :
    S.τ χ y = ∑ θ ∈ (irreducibles_finite L).toFinset, (S.Ar χ θ : ℂ) * θ y := by
  have h := congrFun ((irreducible_character_basis L).2.2.2 (S.τ χ)
    (S.τ_class (blocksVChar_isClassFunction (AddSubgroup.subset_closure hχ)))) y
  rw [Finset.sum_apply] at h
  rw [h]
  refine Finset.sum_congr rfl fun θ hθ => ?_
  rw [Set.Finite.mem_toFinset] at hθ
  rw [Pi.smul_apply, smul_eq_mul, S.inner_τ hχ hθ]

theorem two_ma (χ : G → ℂ) (θ : L → ℂ) : 2 * (S.ma χ θ : ℤ) = S.Ar χ θ + S.M χ θ := by
  simp only [Ar, M]
  ring

theorem two_mb (χ : G → ℂ) (θ : L → ℂ) : 2 * (S.mb χ θ : ℤ) = S.Ar χ θ - S.M χ θ := by
  simp only [Ar, M]
  ring

end WardSetup

end CFSG.Walter.Ward

/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Steinberg/TwistedD4/Perfect.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `congr 1; push_cast; ring` → `exact congrArg _ (by push_cast; ring)` in `commutator_xPar_d4Root` (`congr 1` loops on v4.37).

public import CFSG.Adapters.SpecialLinearPerfect
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootConj
public import CFSG.LieType.Chevalley.RootOps.All
public import CFSG.LieType.Chevalley.RootOps.Cert.D4Tab
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.Instance
public import CFSG.LieType.Chevalley.RootOps.Poly
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Perfect
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Group
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartB
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.TwistedD4.Datum
public import CFSG.LieType.Steinberg.TwistedD4.Defs
public import CFSG.LieType.Steinberg.TwistedD4.Fixed
public import CFSG.LieType.Steinberg.TwistedD4.Local
public import CFSG.LieType.Steinberg.TwistedD4.RankOne
public import CFSG.LieType.Steinberg.TwistedD4.Roots
public import CFSG.LieType.Steinberg.TwistedD4.Unipotent
public import CFSG.LieType.Steinberg.TwistedD4.Weyl
public import CFSG.LieType.Steinberg.TwistedE6.Defs
public import CFSG.LieType.Steinberg.TwistedE6.Local
public import CFSG.LieType.Steinberg.TwistedE6.Roots
public import CFSG.LieType.Universal.RootData
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Certificates.Certificate48
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Steinberg.TwistedD4

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Steinberg
open CFSG.LieType.Steinberg.Adjoint CFSG.LieType.CurtisTits
open scoped commutatorElement

variable {K : Type} [Field K]

local notation "𝕩" => xPar (rootOperatorFamily d4)

theorem isRoot_d4Root
    {k : ℕ} (hk : k < (Tag.rootCertificate d4).roots.length) :
    IsRoot d4 (d4Root k) :=
  RootCertificate.isRoot_root (Tag.rootCertificate_check d4) k hk

theorem rho_d4Root_22 : rho (d4Root 22) = d4Root 22 := by decide

theorem rho_d4Root_21 : rho (d4Root 21) = d4Root 21 := by decide

theorem d4Root_two : d4Root 2 = Pi.single (nd 2) 1 := by decide

theorem commutator_xPar_d4Root
    (s t : K) :
    ⁅𝕩 (d4Root 22) s, 𝕩 (d4Root 21) t⁆ = 𝕩 (Pi.single (nd 2) 1) (s * t) := by
  have h22 : 22 < (Tag.rootCertificate d4).roots.length := by decide
  have h21 : 21 < (Tag.rootCertificate d4).roots.length := by decide
  have h2 : 2 < (Tag.rootCertificate d4).roots.length := by decide
  have hcheck : RootOps.repCheck d4 22 21 [(1, 1, 2, 1)] = true := by decide +kernel
  have key := commutator_eltElement_of_repCheck (τ := d4)
    (RootOps.d4_allValid : RootOps.allValid d4 = true) hcheck h2
    (α := ⟨d4Root 22, isRoot_d4Root h22⟩) (β := ⟨d4Root 21, isRoot_d4Root h21⟩)
    (RootOps.rootPos_eq h22 rfl) (RootOps.rootPos_eq h21 rfl) s t
  have hr : RootOps.rootAt d4 2 h2 = ⟨Pi.single (nd 2) 1, isRoot_single d4 (nd 2)⟩ :=
    Subtype.ext d4Root_two
  rw [commutatorElement_def, xPar_of_isRoot (isRoot_d4Root h22),
    xPar_of_isRoot (isRoot_d4Root h21), xPar_of_isRoot (isRoot_single d4 (nd 2)), key, hr]
  exact congrArg _ (by push_cast; ring)

section Fundamental

variable {σ : K →+* K} (hσ : ∀ c, σ (σ (σ c)) = c)
include hσ

theorem xPar_d4Root_mem_twistedGroup
    {k : ℕ} (hk : k < (Tag.rootCertificate d4).roots.length)
    (hfix : rho (d4Root k) = d4Root k) {c : K} (hc : σ c = c) :
    𝕩 (d4Root k) c ∈ twistedGroup σ :=
  twistedRootSubgroupD4_le_twistedGroup σ (isRoot_proj (isRoot_d4Root hk))
    (xPar_mem_of_fixed hσ (isRoot_d4Root hk) hfix hc)

theorem twistedRootGroup_long_le_commutator :
    twistedRootGroup σ (Pi.single (ng 0) 1) ≤ commutator (twistedGroup σ) := by
  intro x hx
  rw [mem_twistedRootGroup] at hx
  obtain ⟨c, hc, hxc⟩ := (mem_twistedRootSubgroupD4_iff_of_fixed hσ (isRoot_single d4 (nd 2))
    proj_single_two rho_single_two _).1 hx
  have h22 : 22 < (Tag.rootCertificate d4).roots.length := by decide
  have h21 : 21 < (Tag.rootCertificate d4).roots.length := by decide
  set y : twistedGroup σ := ⟨_, xPar_d4Root_mem_twistedGroup hσ h22 rho_d4Root_22 hc⟩
  set z : twistedGroup σ := ⟨_, xPar_d4Root_mem_twistedGroup hσ h21 rho_d4Root_21 (map_one σ)⟩
  have e : x = ⁅y, z⁆ := by
    apply Subtype.ext
    simp only [commutatorElement_def, Subgroup.coe_mul, Subgroup.coe_inv, y, z]
    rw [← commutatorElement_def, commutator_xPar_d4Root, mul_one, hxc]
  rw [e]
  exact Subgroup.commutator_mem_commutator (Subgroup.mem_top y) (Subgroup.mem_top z)

theorem twistedRootGroup_short_le_commutator
    (hSL : Group.IsPerfect (Matrix.SpecialLinearGroup (Fin 2) K)) :
    twistedRootGroup σ (Pi.single (ng 1) 1) ≤ commutator (twistedGroup σ) := by
  intro x hx
  rw [mem_twistedRootGroup] at hx
  obtain ⟨c, hc⟩ := (mem_twistedRootSubgroupD4_iff_of_orbit hσ (isRoot_single d4 (nd 0))
    proj_single_zero rho_single_zero_ne _).1 hx
  have e : x = slShort σ hσ (sl2Upper c) := by
    apply Subtype.ext
    rw [slShort_upper, hc, xOrbit_single]
  have hmem : sl2Upper c ∈ commutator (Matrix.SpecialLinearGroup (Fin 2) K) := by
    rw [Group.isPerfect_def.1 hSL]
    exact Subgroup.mem_top _
  have hle : (commutator (Matrix.SpecialLinearGroup (Fin 2) K)).map (slShort σ hσ) ≤
      commutator (twistedGroup σ) := by
    rw [commutator_def, commutator_def, Subgroup.map_commutator]
    exact Subgroup.commutator_mono le_top le_top
  rw [e]
  exact hle (Subgroup.mem_map_of_mem _ hmem)

theorem twistedRootGroup_single_le_commutator
    (hSL : Group.IsPerfect (Matrix.SpecialLinearGroup (Fin 2) K)) (i : Fin (Tag.rank .G2)) :
    twistedRootGroup σ (Pi.single i 1) ≤ commutator (twistedGroup σ) := by
  match i with
  | ⟨0, _⟩ => exact twistedRootGroup_long_le_commutator hσ
  | ⟨1, _⟩ => exact twistedRootGroup_short_le_commutator hσ hSL

theorem twistedGroup_isPerfect
    (hSL : Group.IsPerfect (Matrix.SpecialLinearGroup (Fin 2) K)) :
    Group.IsPerfect (twistedGroup σ) :=
  isPerfect_of_rootGroup_single_le_commutator (twistedDatum_isCTGroupDatum σ hσ)
    (twistedDatum_steinbergExtras σ hσ).two_smul_le
    fun i => twistedRootGroup_single_le_commutator hσ hSL i

end Fundamental

theorem sigma_three_of_card [Finite K] {σ : K →+* K} {q : ℕ} (hK : Nat.card K = q ^ 3)
    (hσq : ∀ c, σ c = c ^ q) (c : K) : σ (σ (σ c)) = c := by
  have := Fintype.ofFinite K
  rw [hσq, hσq, hσq, ← pow_mul, ← pow_mul, show q * (q * q) = q ^ 3 by ring, ← hK,
    Nat.card_eq_fintype_card, FiniteField.pow_card]

theorem four_le_pow_three {q : ℕ} (hq : 2 ≤ q) : 4 ≤ q ^ 3 :=
  calc 4 ≤ 2 ^ 3 := by norm_num
    _ ≤ q ^ 3 := Nat.pow_le_pow_left hq 3

theorem twistedGroup_isPerfect_of_card
    [Finite K] {σ : K →+* K} {q : ℕ} (hq : 2 ≤ q)
    (hK : Nat.card K = q ^ 3) (hσq : ∀ c, σ c = c ^ q) : Group.IsPerfect (twistedGroup σ) :=
  twistedGroup_isPerfect (sigma_three_of_card hK hσq)
    (CFSG.ClassicalModels.specialLinear_isPerfect_two_of_four_le_card K
      (hK ▸ four_le_pow_three hq))

end CFSG.LieType.Steinberg.TwistedD4

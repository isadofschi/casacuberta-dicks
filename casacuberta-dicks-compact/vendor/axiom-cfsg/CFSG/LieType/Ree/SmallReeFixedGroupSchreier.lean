/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Ree/SmallReeFixedGroupSchreier.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.OrderReductions.ActionPrimeCore
public import CFSG.Assembly.OrderReductions.ClassTwoCubic
public import CFSG.Assembly.OrderReductions.ClassTwoPairing
public import CFSG.Assembly.OrderReductions.FrattiniAutomorphisms
public import CFSG.Assembly.OrderReductions.InvariantQuotient
public import CFSG.Assembly.OrderReductions.InvolutionGraph
public import CFSG.Assembly.OrderReductions.OddCore
public import CFSG.Assembly.OrderReductions.PrimeComplementCore
public import CFSG.Assembly.OrderReductions.PrimeCore
public import CFSG.Assembly.OrderReductions.StrongEmbedding
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FixedBruhatDecomposition
public import CFSG.LieType.Ree.FixedMonomialQuotient
public import CFSG.LieType.Ree.FixedSubgroupData
public import CFSG.LieType.Ree.LargeReeSylowOpposition
public import CFSG.LieType.Ree.ReeGenericPerfect
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Ree.SmallReeBorelCosetAction
public import CFSG.LieType.Ree.SmallReeFrattini
public import CFSG.LieType.Ree.SmallReeFrattiniTorusNormalizer
public import CFSG.LieType.Ree.SmallReeSylowTorusSchreier
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.ScalarSemilinearNormalizer
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.PUnit
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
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
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Tower
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.TensorProduct.Finite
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
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Ree

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley
open CFSG.LocalAnalysis.ComponentInitial CFSG.OrderReductions.FrattiniAutomorphisms
open CFSG.ComponentClassification.OuterAutomorphisms (Outer)

section Transport

variable {P Q : Type*} [Group P] [Group Q] {K : Type*} [Field K]

theorem map_frattini_mulEquiv (ι : P ≃* Q) : (frattini P).map ι.toMonoidHom = frattini Q := by
  refine le_antisymm ?_ fun x hx => ?_
  · rw [Subgroup.map_le_iff_le_comap]
    exact frattini_le_comap_frattini_of_surjective ι.surjective
  · have h := frattini_le_comap_frattini_of_surjective (φ := ι.symm.toMonoidHom) ι.symm.surjective
    exact ⟨ι.symm x, h hx, by simp⟩

theorem frattini_eq_comap_mulEquiv (ι : P ≃* Q) :
    frattini P = (frattini Q).comap ι.toMonoidHom := by
  rw [← map_frattini_mulEquiv ι, Subgroup.comap_map_eq_self_of_injective ι.injective]

theorem frattiniScalarRep_eq_of_comm (ι : P ≃* Q) (e : Additive (P ⧸ frattini P) ≃+ K)
    (e' : Additive (Q ⧸ frattini Q) ≃+ K)
    (he : ∀ x : P, e (Additive.ofMul (x : P ⧸ frattini P)) =
      e' (Additive.ofMul (ι x : Q ⧸ frattini Q)))
    {α : MulAut P} {β : MulAut Q} (h : ∀ x, ι (α x) = β (ι x)) :
    frattiniScalarRep e α = frattiniScalarRep e' β := by
  have key : ∀ y, (frattiniScalarRep e α).toAdd y = (frattiniScalarRep e' β).toAdd y := by
    intro y
    obtain ⟨x, hx⟩ := QuotientGroup.mk_surjective (Additive.toMul (e.symm y))
    have hy : e.symm y = Additive.ofMul (x : P ⧸ frattini P) := by
      rw [hx]
      rfl
    have hy' : e'.symm y = Additive.ofMul (ι x : Q ⧸ frattini Q) := by
      rw [AddEquiv.symm_apply_eq, ← he, ← hy, AddEquiv.apply_symm_apply]
    rw [frattiniScalarRep_apply, frattiniScalarRep_apply, hy, hy', toMul_ofMul, toMul_ofMul]
    change e (Additive.ofMul (quotientAutomorphism (frattini P) α
        (QuotientGroup.mk' (frattini P) x))) =
      e' (Additive.ofMul (quotientAutomorphism (frattini Q) β
        (QuotientGroup.mk' (frattini Q) (ι x))))
    rw [quotientAutomorphism_apply, quotientAutomorphism_apply, QuotientGroup.mk'_apply,
      QuotientGroup.mk'_apply, he, h]
  exact Multiplicative.toAdd.injective (AddEquiv.ext key)

end Transport

theorem small_Ree_fixed_group_Schreier
    (a : ℕ) (ha : 1 ≤ a) (K : Type) [Field K] [Finite K]
    [CharP K ReeTag.G2.prime] (hK : Nat.card K = 3 ^ (2 * a + 1)) :
    Group.IsSolvable (Outer (ReeTag.G2.reeGamma K a)) := by
  obtain ⟨w₀, hw₀, -⟩ := weyl_longest_element ReeTag.G2.tag
  obtain ⟨hn, hηξ, hfaith, htrans, -, -, hreg, hcardΩ, -, -, ⟨⟨P, hPp, hPmax⟩, rfl⟩, hstab, hUn,
    -, hNUV⟩ := small_Ree_Borel_coset_Sylow_action a K hK w₀ hw₀
  obtain ⟨-, -, -, -, -, -, -, hΦ₀, π, -, hπs, hπker, e₀, he₀, hT₀⟩ :=
    small_Ree_positive_Frattini_quotient a ha K hK
  set Γ := ReeTag.G2.reeGamma K a with hΓ
  set B' := (ReeTag.G2.reeFixedBorel K a).subgroupOf Γ with hB'
  set U' := (ReeTag.G2.reeFixedPosUnipotent K a).subgroupOf Γ with hU'
  set n' : Γ := ⟨_, hn⟩ with hn'
  have hUΓ : ReeTag.G2.reeFixedPosUnipotent K a ≤ Γ := ReeTag.reeFixedPosUnipotent_le_reeGamma
  have hHΓ : ReeTag.G2.reeFixedTorus K a ≤ Γ :=
    ReeTag.reeFixedTorus_le_reeFixedBorel.trans ReeTag.reeFixedBorel_le_reeGamma
  have hq : 3 ≤ 3 ^ (2 * a + 1) := Nat.le_self_pow (by omega) 3
  have hq3 : 3 ≤ (3 ^ (2 * a + 1)) ^ 3 := hq.trans (Nat.le_self_pow (by norm_num) _)
  have hΩ : 3 ≤ Nat.card (Γ ⧸ B') := by
    rw [hcardΩ]
    omega
  set ι : U' ≃* ReeTag.G2.reeFixedPosUnipotent K a := Subgroup.subgroupOfEquivOfLe hUΓ with hι
  set π' : U' →* Multiplicative K := π.comp ι.toMonoidHom with hπ'
  have hπ's : Function.Surjective π' := hπs.comp ι.surjective
  have hΦ' : frattini U' = π'.ker := by
    rw [frattini_eq_comap_mulEquiv ι, hπ', ← MonoidHom.comap_ker, hπker, hΦ₀]
  set e : Additive (U' ⧸ frattini U') ≃+ K := MulEquiv.toAdditiveLeft
    ((QuotientGroup.quotientMulEquivOfEq hΦ').trans
      (QuotientGroup.quotientKerEquivOfSurjective π' hπ's)) with he
  have hee : ∀ x : U', e (Additive.ofMul (x : U' ⧸ frattini U')) =
      e₀ (Additive.ofMul (ι x : ReeTag.G2.reeFixedPosUnipotent K a ⧸
        frattini (ReeTag.G2.reeFixedPosUnipotent K a))) := fun x => by
    rw [he₀]
    rfl
  have hT : (((Subgroup.normalizer ((U'.map (MulAut.conj n').toMonoidHom : Subgroup Γ) :
      Set Γ)).subgroupOf (Subgroup.normalizer (U' : Set Γ))).map
        U'.normalizerMonoidHom).map (frattiniScalarRep e) = scalarAddAut K := by
    rw [← hT₀]
    ext f
    constructor
    · rintro ⟨φ, ⟨t, ht, rfl⟩, rfl⟩
      have htH : ((t : Γ) : ModGL ReeTag.G2.tag K) ∈ ReeTag.G2.reeFixedTorus K a := by
        have h : (t : Γ) ∈ Subgroup.normalizer (U' : Set Γ) ⊓
            Subgroup.normalizer ((U'.map (MulAut.conj n').toMonoidHom : Subgroup Γ) :
              Set Γ) :=
          Subgroup.mem_inf.2 ⟨t.2, ht⟩
        rw [hNUV] at h
        exact h
      exact ⟨ReeTag.G2.reeFixedTorusConj K a ⟨_, htH⟩, ⟨_, rfl⟩,
        (frattiniScalarRep_eq_of_comm ι e e₀ hee fun x => Subtype.ext rfl).symm⟩
    · rintro ⟨φ, ⟨h, rfl⟩, rfl⟩
      have hmem : (⟨h, hHΓ h.2⟩ : Γ) ∈ Subgroup.normalizer (U' : Set Γ) ⊓
          Subgroup.normalizer ((U'.map (MulAut.conj n').toMonoidHom : Subgroup Γ) : Set Γ) := by
        rw [hNUV]
        exact h.2
      exact ⟨U'.normalizerMonoidHom ⟨_, (Subgroup.mem_inf.1 hmem).1⟩,
        ⟨⟨_, (Subgroup.mem_inf.1 hmem).1⟩, (Subgroup.mem_inf.1 hmem).2, rfl⟩,
        frattiniScalarRep_eq_of_comm ι e e₀ hee fun x => Subtype.ext rfl⟩
  have hUξ : U' ≤ MulAction.stabilizer Γ (QuotientGroup.mk 1 : Γ ⧸ B') := by
    rw [hstab]
    intro x hx
    rw [Subgroup.mem_subgroupOf] at hx ⊢
    exact ReeTag.reeFixedPosUnipotent_le_reeFixedBorel hx
  have hUn' : (U'.subgroupOf (MulAction.stabilizer Γ (QuotientGroup.mk 1 : Γ ⧸ B'))).Normal := by
    rw [hstab]
    exact hUn
  have hw : n' • (QuotientGroup.mk 1 : Γ ⧸ B') ≠ QuotientGroup.mk 1 := by
    rw [MulAction.Quotient.smul_mk, smul_eq_mul, mul_one]
    exact hηξ
  have : Finite Γ := inferInstance
  exact small_Ree_Sylow_torus_Schreier_criterion hΩ (QuotientGroup.mk 1 : Γ ⧸ B')
    (p := 3) ⟨U', hPp, hPmax⟩ hUξ hUn' (fun ω ω' hω hω' => (hreg ω ω' hω hω').exists) n' hw
    (n := 2 * a + 1) (by omega) hK e hT

end CFSG.LieType.Ree

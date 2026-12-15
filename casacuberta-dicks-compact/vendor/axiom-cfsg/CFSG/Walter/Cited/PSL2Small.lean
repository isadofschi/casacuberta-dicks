/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Cited/PSL2Small.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2Cardinality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2Cardinality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.PSL2Facts.Odd
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar

public section

namespace CFSG.Walter.Suzuki

open scoped MatrixGroups
open CFSG.GorensteinWalter

theorem four_dvd_sq_sub_one {q : ℕ} (hq : Odd q) : 4 ∣ q ^ 2 - 1 := by
  obtain ⟨k, rfl⟩ := hq
  exact ⟨k * (k + 1), by
    have : (2 * k + 1) ^ 2 = 4 * (k * (k + 1)) + 1 := by ring
    omega⟩

theorem eight_dvd_sq_sub_one {q : ℕ} (hq : Odd q) : 8 ∣ q ^ 2 - 1 := by
  have := sq_mod_eight_of_odd hq
  have h1 : 1 ≤ q ^ 2 := Nat.one_le_pow _ _ hq.pos
  omega

theorem factorization_two_twelve : (12 : ℕ).factorization 2 = 2 := by
  rw [show (12 : ℕ) = 2 ^ 2 * 3 by norm_num, Nat.factorization_mul (by norm_num) (by norm_num),
    Finsupp.add_apply, Nat.Prime.factorization_pow Nat.prime_two,
    Nat.factorization_eq_zero_of_not_dvd (by norm_num)]
  simp

theorem subsingleton_sylow_two_of_card_twelve {X : Type*} [Group X] [Finite X]
    (hX : Nat.card X = 12)
    (hC : ∀ u : X, orderOf u = 2 → Nat.card (Subgroup.centralizer ({u} : Set X)) = 4) :
    Subsingleton (Sylow 2 X) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have h4 : ∀ T : Sylow 2 X, Nat.card (T : Subgroup X) = 4 := by
    intro T
    rw [T.card_eq_multiplicity, hX, factorization_two_twelve]
    norm_num
  refine ⟨fun T₁ T₂ => ?_⟩
  have hne : (T₁ : Subgroup X) ⊓ T₂ ≠ ⊥ := by
    intro hbot
    have hinj : Function.Injective
        (fun x : ↥(T₁ : Subgroup X) × ↥(T₂ : Subgroup X) => (x.1 : X) * x.2) := by
      rintro ⟨a, b⟩ ⟨a', b'⟩ hab
      simp only at hab
      have h1 : (a' : X)⁻¹ * a = b' * (b : X)⁻¹ := by
        calc (a' : X)⁻¹ * a = (a' : X)⁻¹ * (a * b) * (b : X)⁻¹ := by group
          _ = (a' : X)⁻¹ * (a' * b') * (b : X)⁻¹ := by rw [hab]
          _ = b' * (b : X)⁻¹ := by group
      have hmem : (a' : X)⁻¹ * a ∈ (T₁ : Subgroup X) ⊓ T₂ :=
        ⟨T₁.mul_mem (T₁.inv_mem a'.2) a.2, h1 ▸ T₂.mul_mem b'.2 (T₂.inv_mem b.2)⟩
      rw [hbot, Subgroup.mem_bot, inv_mul_eq_one] at hmem
      have hb : (b : X) = b' := by
        rw [hmem] at hab
        exact mul_left_cancel hab
      exact Prod.ext (Subtype.ext hmem.symm) (Subtype.ext hb)
    have := Nat.card_le_card_of_injective _ hinj
    rw [Nat.card_prod, h4, h4, hX] at this
    norm_num at this
  have h2dvd : 2 ∣ Nat.card ((T₁ : Subgroup X) ⊓ T₂ : Subgroup X) := by
    have hp : IsPGroup 2 ((T₁ : Subgroup X) ⊓ T₂ : Subgroup X) :=
      T₁.isPGroup.to_le inf_le_left
    rcases hp.card_eq_or_dvd with h1 | h2
    · exact absurd (Subgroup.card_eq_one.mp h1) hne
    · exact h2
  obtain ⟨u, hu⟩ := exists_prime_orderOf_dvd_card' 2 h2dvd
  have hu' : orderOf (u : X) = 2 := by rw [Subgroup.orderOf_coe, hu]
  have hle : ∀ T : Sylow 2 X, (u : X) ∈ T →
      (T : Subgroup X) = Subgroup.centralizer ({(u : X)} : Set X) := by
    intro T huT
    have hab := IsPGroup.isMulCommutative_of_card_eq_prime_sq (p := 2) (G := T)
      (by rw [h4]; norm_num)
    refine Subgroup.eq_of_le_of_card_ge ?_ (by rw [hC u hu', h4])
    intro x hx
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact congrArg Subtype.val (hab.is_comm.comm ⟨x, hx⟩ ⟨u, huT⟩)
  exact Sylow.ext ((hle T₁ u.2.1).trans (hle T₂ u.2.2).symm)

variable (K : Type) [Field K] [Finite K]

theorem two_dvd_card_psl2 (hK : IsOddPrimePower (Nat.card K)) : 2 ∣ Nat.card PSL(2, K) := by
  rw [psl2_card_formula K hK]
  have hodd : Odd (Nat.card K) := by
    obtain ⟨p, n, -, hp, -, h⟩ := hK
    rw [h]
    exact hp.pow
  obtain ⟨m, hm⟩ := four_dvd_sq_sub_one hodd
  rw [hm, show Nat.card K * (4 * m) = 2 * (2 * (Nat.card K * m)) by ring,
    Nat.mul_div_cancel_left _ (by norm_num)]
  exact dvd_mul_right 2 _

theorem eq_three_or_five_of_isMulCommutative {p f : ℕ} [Fact p.Prime] (hK : Nat.card K = p ^ f)
    (hp : Odd p) (hf : 0 < f) {t : PSL(2, K)} (ht : orderOf t = 2)
    (hab : IsMulCommutative (Subgroup.centralizer ({t} : Set PSL(2, K)))) :
    p ^ f = 3 ∨ p ^ f = 5 := by
  obtain ⟨h1, h3⟩ := psl2_centralizer_involution K hK hp hf ht
  have key : ∀ n : ℕ,
      Nonempty (Subgroup.centralizer ({t} : Set PSL(2, K)) ≃* DihedralGroup n) → n = 1 ∨ n = 2 := by
    rintro n ⟨e⟩
    by_contra hn
    simp only [not_or] at hn
    apply DihedralGroup.not_commutative hn.1 hn.2
    exact ⟨⟨fun a b => e.symm.injective (by rw [map_mul, map_mul]; exact hab.is_comm.comm _ _)⟩⟩
  have hp3 : 3 ≤ p := by
    have := (Fact.out : p.Prime).two_le
    rcases hp with ⟨k, hk⟩
    omega
  have hq3 : 3 ≤ p ^ f := hp3.trans (Nat.le_self_pow hf.ne' p)
  have hq : p ^ f % 4 = 1 ∨ p ^ f % 4 = 3 := by
    have := Nat.odd_iff.mp (hp.pow (n := f))
    omega
  rcases hq with hq | hq
  · obtain ⟨-, he⟩ := h1 hq
    have := key _ he
    omega
  · obtain ⟨-, he⟩ := h3 hq
    have := key _ he
    omega

theorem card_centralizer_of_card_three {p f : ℕ} [Fact p.Prime] (hK : Nat.card K = p ^ f)
    (hp : Odd p) (hf : 0 < f) (h3 : p ^ f = 3) {t : PSL(2, K)} (ht : orderOf t = 2) :
    Nat.card (Subgroup.centralizer ({t} : Set PSL(2, K))) = 4 := by
  obtain ⟨-, h⟩ := psl2_centralizer_involution K hK hp hf ht
  rw [(h (by rw [h3])).1, h3]

theorem card_psl2_of_card {q : ℕ} (hK : IsOddPrimePower (Nat.card K)) (hq : Nat.card K = q) :
    Nat.card PSL(2, K) = q * (q ^ 2 - 1) / 2 := by
  rw [psl2_card_formula K hK, hq]

theorem subsingleton_ringEquiv_of_card_prime {p : ℕ} [Fact p.Prime] (hK : Nat.card K = p) :
    Subsingleton (K ≃+* K) := by
  have := Fintype.ofFinite K
  have hKF : Fintype.card K = p := by rw [← Nat.card_eq_fintype_card, hK]
  have : CharP K p := charP_of_card_eq_prime hKF
  let e : ZMod p ≃+* K := ZMod.ringEquiv K hKF
  refine ⟨fun σ τ => RingEquiv.ext fun x => ?_⟩
  obtain ⟨a, rfl⟩ := e.surjective x
  have h1 : (σ : K →+* K).comp (e : ZMod p →+* K) = (τ : K →+* K).comp e :=
    RingHom.ext_zmod _ _
  exact DFunLike.congr_fun h1 a

theorem card_mulAut_psl2_le_of_card_five (hK : Nat.card K = 5) :
    Nat.card (MulAut PSL(2, K)) ≤ 120 := by
  have : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩
  have hpp : IsOddPrimePower (Nat.card K) :=
    ⟨5, 1, Nat.prime_five, by decide, le_rfl, by rw [hK]; norm_num⟩
  have h3 : 3 < Nat.card K := by rw [hK]; norm_num
  have hsub := subsingleton_ringEquiv_of_card_prime K hK
  have hR : Nat.card (K ≃+* K) = 1 := by
    have : Unique (K ≃+* K) :=
      { default := RingEquiv.refl K, uniq := fun _ => Subsingleton.elim _ _ }
    exact Nat.card_unique
  have hP : Nat.card (PGammaL2 K) = 120 := by
    rw [SemidirectProduct.card, pgl2_card_formula, hR, hK]
    norm_num
  have : Finite (PGammaL2 K) := Nat.finite_of_card_ne_zero (by rw [hP]; norm_num)
  have := Nat.card_le_card_of_surjective _
    (pGammaL2ToMulAutPSL2_surjective K (p := 5) (f := 1) (by rw [hK]; norm_num) hpp h3)
  rwa [hP] at this

end CFSG.Walter.Suzuki

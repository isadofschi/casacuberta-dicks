/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/PFchapter1section1/proposition_2_a.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.proposition_1_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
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
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms.Finite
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
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

namespace CFSG.BenderSuzuki
namespace PFchapter1section1

open PFAppendixIII

/-!
# Peterfalvi, Part II, Chapter I, Section 1, Proposition 2(a)
-/

public theorem not_isInvolution_of_mem_odd_subgroup
    {G : Type*} [Group G] [Finite G] (K : Subgroup G)
    (hKodd : Odd (Nat.card K)) {x : G} (hxK : x ∈ K) :
    ¬ IsInvolution x := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  intro hx
  let xK : K := ⟨x, hxK⟩
  have hxK_sq : xK ^ 2 = 1 := by
    ext
    simpa [xK] using hx.sq_eq_one
  have hxK_ne : xK ≠ 1 := by
    intro h
    exact hx.ne_one (Subtype.ext_iff.mp h)
  have htwo_dvd : 2 ∣ orderOf xK := by
    rw [orderOf_eq_prime hxK_sq hxK_ne]
  have horder_dvd : orderOf xK ∣ Nat.card K :=
    orderOf_dvd_natCard xK
  have horder_odd : Odd (orderOf xK) :=
    Odd.of_dvd_nat hKodd horder_dvd
  exact horder_odd.not_two_dvd_nat htwo_dvd

public theorem rightConjugateElem_comp
    {G : Type*} [Group G] (x a b : G) :
    rightConjugateElem (rightConjugateElem x a) b =
      rightConjugateElem x (a * b) := by
  simp [rightConjugateElem, mul_assoc]

/-- If two involutions have odd-order product, an element of the cyclic
subgroup generated by that product conjugates the first involution to the second. -/
public theorem exists_zpowers_conjugator_of_odd_product
    {G : Type*} [Group G] {s v : G}
    (hs : IsInvolution s) (hv : IsInvolution v)
    (hodd : Odd (orderOf (s * v))) :
    ∃ g : G, g ∈ Subgroup.zpowers (s * v) ∧
      rightConjugateElem s g = v := by
  rcases hodd with ⟨m, hm⟩
  let r : G := s * v
  let k : ℕ := m + 1
  have hsInv : s⁻¹ = s := hs.inv_eq_self
  have hvInv : v⁻¹ = v := hv.inv_eq_self
  have hss : s * s = 1 := by
    simpa [pow_two] using hs.sq_eq_one
  have hsem : SemiconjBy s r r⁻¹ := by
    change s * (s * v) = (s * v)⁻¹ * s
    rw [mul_inv_rev, hsInv, hvInv, ← mul_assoc, hss, one_mul, mul_assoc,
      hss, mul_one]
  have hsrk : s * r ^ k = (r ^ k)⁻¹ * s := by
    have h := hsem.pow_right k
    simpa [inv_pow] using h.eq
  have hpowOrder : r ^ (2 * m + 1) = 1 := by
    have h := pow_orderOf_eq_one r
    simpa [r, hm] using h
  have htwoK : 2 * k = (2 * m + 1) + 1 := by
    dsimp [k]
    omega
  have hpowTwoK : r ^ (2 * k) = r := by
    rw [htwoK, pow_succ, hpowOrder, one_mul]
  refine ⟨r ^ k, (Subgroup.zpowers r).pow_mem (Subgroup.mem_zpowers r) k, ?_⟩
  dsimp [rightConjugateElem]
  calc
    (r ^ k)⁻¹ * s * r ^ k = (s * r ^ k) * r ^ k := by rw [hsrk]
    _ = s * (r ^ k * r ^ k) := by rw [mul_assoc]
    _ = s * r ^ (2 * k) := by
      rw [← pow_add]
      congr 2
      omega
    _ = s * r := by rw [hpowTwoK]
    _ = v := by
      dsimp [r]
      rw [← mul_assoc, hss, one_mul]

public theorem exists_involution_conjugator_of_odd_product
    {G : Type*} [Group G] {s v : G}
    (hs : IsInvolution s) (hv : IsInvolution v)
    (hsv : s ≠ v) (hodd : Odd (orderOf (s * v))) :
    ∃ u : G, IsInvolution u ∧ rightConjugateElem s u = v := by
  classical
  rcases hodd with ⟨m, hm⟩
  let r : G := s * v
  let k : ℕ := m + 1
  have hs_inv : s⁻¹ = s := hs.inv_eq_self
  have hv_inv : v⁻¹ = v := hv.inv_eq_self
  have hss : s * s = 1 := by
    simpa [pow_two] using hs.sq_eq_one
  have hsem : SemiconjBy s r r⁻¹ := by
    change s * (s * v) = (s * v)⁻¹ * s
    rw [mul_inv_rev, hs_inv, hv_inv, ← mul_assoc, hss, one_mul, mul_assoc, hss,
      mul_one]
  have hsrk : s * r ^ k = (r ^ k)⁻¹ * s := by
    have h := hsem.pow_right k
    simpa [inv_pow] using h.eq
  have hpow_order : r ^ (2 * m + 1) = 1 := by
    have h := pow_orderOf_eq_one r
    simpa [r, hm] using h
  have htwo_k : 2 * k = (2 * m + 1) + 1 := by
    dsimp [k]
    omega
  have hpow_two_k : r ^ (2 * k) = r := by
    rw [htwo_k, pow_succ, hpow_order, one_mul]
  let u : G := s * r ^ k
  have hu_sq : u ^ 2 = 1 := by
    change (s * r ^ k) ^ 2 = 1
    rw [pow_two]
    calc
      (s * r ^ k) * (s * r ^ k) =
          ((r ^ k)⁻¹ * s) * (s * r ^ k) := by rw [hsrk]
      _ = 1 := by
        rw [mul_assoc, ← mul_assoc s s (r ^ k), hss, one_mul, inv_mul_cancel]
  have hconj : rightConjugateElem s u = v := by
    change (s * r ^ k)⁻¹ * s * (s * r ^ k) = v
    calc
      (s * r ^ k)⁻¹ * s * (s * r ^ k) =
          (r ^ k)⁻¹ * s * s * (s * r ^ k) := by
        simp [mul_assoc, hs_inv]
      _ = (r ^ k)⁻¹ * s * r ^ k := by
        simp [mul_assoc, hss]
      _ = (s * r ^ k) * r ^ k := by rw [← hsrk]
      _ = s * r ^ (2 * k) := by
        rw [mul_assoc, ← pow_add, show k + k = 2 * k by omega]
      _ = s * r := by rw [hpow_two_k]
      _ = v := by
        dsimp [r]
        rw [← mul_assoc, hss, one_mul]
  have hu_ne : u ≠ 1 := by
    intro hu
    have hv_eq_s : v = s := by
      rw [← hconj, hu]
      simp [rightConjugateElem]
    exact hsv hv_eq_s.symm
  exact ⟨u, ⟨hu_ne, hu_sq⟩, hconj⟩

private theorem mem_normalizer_zpowers_of_commute
    {G : Type*} [Group G] {a g : G} (hga : Commute g a) :
    g ∈ Subgroup.normalizer (Subgroup.zpowers a : Set G) := by
  rw [Subgroup.mem_normalizer_iff]
  intro x
  constructor
  · intro hx
    rcases Subgroup.mem_zpowers_iff.mp hx with ⟨n, rfl⟩
    rw [Subgroup.mem_zpowers_iff]
    refine ⟨n, ?_⟩
    have hcomm : g * a ^ n = a ^ n * g := (hga.zpow_right n).eq
    exact (calc
      g * a ^ n * g⁻¹ = a ^ n := by
        rw [hcomm]
        simp [mul_assoc]).symm
  · intro hx
    rcases Subgroup.mem_zpowers_iff.mp hx with ⟨n, hn⟩
    rw [Subgroup.mem_zpowers_iff]
    refine ⟨n, ?_⟩
    have hcomm : g * a ^ n = a ^ n * g := (hga.zpow_right n).eq
    have hx_eq : x = a ^ n := by
      calc
        x = g⁻¹ * (g * x * g⁻¹) * g := by group
        _ = g⁻¹ * a ^ n * g := by rw [← hn]
        _ = a ^ n := by
          calc
            g⁻¹ * a ^ n * g = g⁻¹ * (a ^ n * g) := by rw [mul_assoc]
            _ = g⁻¹ * (g * a ^ n) := by rw [← hcomm]
            _ = a ^ n := by simp
    exact hx_eq.symm

private theorem exists_involution_mem_zpowers_of_even_order
    {G : Type*} [Group G] [Finite G] {r : G}
    (hr_even : Even (orderOf r)) :
    ∃ w : G, w ∈ Subgroup.zpowers r ∧ IsInvolution w := by
  classical
  let C : Subgroup G := Subgroup.zpowers r
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have htwo_dvd_C : 2 ∣ Nat.card C := by
    simpa [C, Nat.card_zpowers] using hr_even.two_dvd
  obtain ⟨wC, hwC_order⟩ :=
    exists_prime_orderOf_dvd_card' (G := C) 2 htwo_dvd_C
  refine ⟨(wC : G), wC.property, ?_⟩
  have hw_order : orderOf (wC : G) = 2 := by
    rw [Subgroup.orderOf_coe, hwC_order]
  have hw_pow_ne := (orderOf_eq_prime_iff (x := (wC : G)) (p := 2)).mp hw_order
  exact ⟨hw_pow_ne.2, hw_pow_ne.1⟩

private theorem commute_with_zpowers_involution_of_product
    {G : Type*} [Group G] {s u w : G}
    (hs : IsInvolution s) (hu : IsInvolution u) (hw : IsInvolution w)
    (hw_mem : w ∈ Subgroup.zpowers (s * u)) :
    Commute s w ∧ Commute u w := by
  rcases Subgroup.mem_zpowers_iff.mp hw_mem with ⟨n, hn⟩
  have hs_inv : s⁻¹ = s := hs.inv_eq_self
  have hu_inv : u⁻¹ = u := hu.inv_eq_self
  have hw_inv : w⁻¹ = w := hw.inv_eq_self
  have hss : s * s = 1 := by
    simpa [pow_two] using hs.sq_eq_one
  have hs_semiconj : SemiconjBy s (s * u) (s * u)⁻¹ := by
    change s * (s * u) = (s * u)⁻¹ * s
    rw [mul_inv_rev, hs_inv, hu_inv, ← mul_assoc, hss, one_mul, mul_assoc, hss,
      mul_one]
  have hu_semiconj : SemiconjBy u (s * u) (s * u)⁻¹ := by
    change u * (s * u) = (s * u)⁻¹ * u
    simp [hs_inv, hu_inv, mul_assoc]
  constructor
  · change s * w = w * s
    have h := hs_semiconj.zpow_right n
    have hright : ((s * u)⁻¹) ^ n = w := by
      rw [inv_zpow, hn, hw_inv]
    simpa only [hn, hright] using h.eq
  · change u * w = w * u
    have h := hu_semiconj.zpow_right n
    have hright : ((s * u)⁻¹) ^ n = w := by
      rw [inv_zpow, hn, hw_inv]
    simpa only [hn, hright] using h.eq

public theorem involution_mem_Q_of_mem_H
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t) :
    ∀ s : G, s ∈ H → IsInvolution s → s ∈ Q := by
  classical
  let QH : Subgroup H := Q.subgroupOf H
  let DH : Subgroup H := D.subgroupOf H
  have : QH.Normal := by
    simpa [QH] using hA1.Q_normal_in_H
  have hDHodd : Odd (Nat.card DH) := by
    have hmap_card : Nat.card (DH.map H.subtype) = Nat.card DH :=
      Subgroup.card_subtype H DH
    have hmap_eq : DH.map H.subtype = D := by
      change (D.subgroupOf H).map H.subtype = D
      rw [Subgroup.subgroupOf_map_subtype]
      exact inf_of_le_left hA1.D_le_H
    have hcard : Nat.card DH = Nat.card D := by
      rw [← hmap_card, hmap_eq]
    simpa [hcard]
      using hA1.D_odd
  have hsup_top : QH ⊔ DH = ⊤ := by
    rw [← Subgroup.subgroupOf_sup hA1.Q_le_H hA1.D_le_H, hA1.Q_sup_D]
    exact Subgroup.subgroupOf_eq_top.mpr le_rfl
  let φ : DH →* H ⧸ QH := (QuotientGroup.mk' QH).comp DH.subtype
  have hφ_surj : Function.Surjective φ := by
    intro y
    obtain ⟨h, rfl⟩ := QuotientGroup.mk'_surjective (N := QH) y
    have htop : h ∈ QH ⊔ DH := by
      rw [hsup_top]
      trivial
    rcases (Subgroup.mem_sup_of_normal_left.mp htop) with ⟨q, hqQ, d, hdD, hqd⟩
    refine ⟨⟨d, hdD⟩, ?_⟩
    symm
    apply QuotientGroup.eq_iff_div_mem.2
    change h / d ∈ QH
    have hhd : (h : H) = q * d := hqd.symm
    have hdiv : h / d = q := by
      rw [hhd]
      simp [div_eq_mul_inv, mul_assoc]
    simpa [hdiv] using hqQ
  have hφ_range : φ.range = ⊤ :=
    MonoidHom.range_eq_top.mpr hφ_surj
  have hquot_dvd : Nat.card (H ⧸ QH) ∣ Nat.card DH := by
    simpa [hφ_range, Subgroup.card_top] using Subgroup.card_range_dvd φ
  have hquot_odd : Odd (Nat.card (H ⧸ QH)) :=
    Odd.of_dvd_nat hDHodd hquot_dvd
  intro s hsH hs
  let sH : H := ⟨s, hsH⟩
  have hsH_invol : IsInvolution sH := by
    constructor
    · intro h
      exact hs.ne_one (Subtype.ext_iff.mp h)
    · ext
      simpa [sH] using hs.sq_eq_one
  by_contra hsQ
  have hsH_not_QH : sH ∉ QH := by
    intro hsHQ
    exact hsQ hsHQ
  have hsQquot_ne : (sH : H ⧸ QH) ≠ 1 := by
    intro h
    exact hsH_not_QH ((QuotientGroup.eq_one_iff sH).mp h)
  have hsQquot_sq : ((sH : H ⧸ QH) ^ 2) = 1 := by
    simpa using congrArg (fun x : H => (x : H ⧸ QH)) hsH_invol.sq_eq_one
  have hsQquot_inv : IsInvolution (sH : H ⧸ QH) :=
    ⟨hsQquot_ne, hsQquot_sq⟩
  have hno :=
    not_isInvolution_of_mem_odd_subgroup
      (⊤ : Subgroup (H ⧸ QH)) (by simpa [Subgroup.card_top] using hquot_odd)
      (show (sH : H ⧸ QH) ∈ (⊤ : Subgroup (H ⧸ QH)) by trivial)
  exact hno hsQquot_inv

public theorem proposition_2_a
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t) :
    ∀ s u : G, s ∈ H → IsInvolution s → IsInvolution u → u ∉ H →
      Odd (orderOf (s * u)) := by
  classical
  intro s u hsH hs hu hu_not_H
  have hsQ : s ∈ Q := involution_mem_Q_of_mem_H H D Q t hA1 s hsH hs
  by_contra hnot_odd
  have h_even : Even (orderOf (s * u)) := Nat.not_odd_iff_even.mp hnot_odd
  obtain ⟨w, hw_mem, hw⟩ :=
    exists_involution_mem_zpowers_of_even_order (G := G) h_even
  obtain ⟨hs_comm_w, hu_comm_w⟩ :=
    commute_with_zpowers_involution_of_product hs hu hw hw_mem
  have hzp_s_ne : Subgroup.zpowers s ≠ ⊥ := by
    exact Subgroup.zpowers_ne_bot.mpr hs.ne_one
  have hzp_s_le_Q : Subgroup.zpowers s ≤ Q := by
    intro x hx
    rcases Subgroup.mem_zpowers_iff.mp hx with ⟨n, rfl⟩
    exact Q.zpow_mem hsQ n
  have hw_norm_s :
      w ∈ Subgroup.normalizer (Subgroup.zpowers s : Set G) :=
    mem_normalizer_zpowers_of_commute hs_comm_w.symm
  have hwH : w ∈ H :=
    proposition_1_b H D Q t hA1 (Subgroup.zpowers s) hzp_s_ne hzp_s_le_Q hw_norm_s
  have hwQ : w ∈ Q := involution_mem_Q_of_mem_H H D Q t hA1 w hwH hw
  have hzp_w_ne : Subgroup.zpowers w ≠ ⊥ := by
    exact Subgroup.zpowers_ne_bot.mpr hw.ne_one
  have hzp_w_le_Q : Subgroup.zpowers w ≤ Q := by
    intro x hx
    rcases Subgroup.mem_zpowers_iff.mp hx with ⟨n, rfl⟩
    exact Q.zpow_mem hwQ n
  have hu_norm_w :
      u ∈ Subgroup.normalizer (Subgroup.zpowers w : Set G) :=
    mem_normalizer_zpowers_of_commute hu_comm_w
  exact hu_not_H
    (proposition_1_b H D Q t hA1 (Subgroup.zpowers w) hzp_w_ne hzp_w_le_Q hu_norm_w)

end PFchapter1section1
end CFSG.BenderSuzuki

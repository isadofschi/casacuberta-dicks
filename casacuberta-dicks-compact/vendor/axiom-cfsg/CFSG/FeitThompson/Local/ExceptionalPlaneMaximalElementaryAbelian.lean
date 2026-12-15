/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/ExceptionalPlaneMaximalElementaryAbelian.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Local.OutsideSigmaNormalizerRankTwoPlane
import CFSG.FeitThompson.Local.RankThreeNormalAbelianSelfCentralizing
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.Ring.RingNF
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Algebra.Order.BigOperators.Expect
import Mathlib.Analysis.Complex.Order
import Mathlib.CategoryTheory.Category.Init
import Mathlib.Tactic.ContinuousFunctionalCalculus
import Mathlib.Tactic.Positivity.Finset

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent

variable {G : Type*} [Group G] {p : ℕ} {M A₀ A P : Subgroup G}

theorem not_normalizer_sylow_le_of_notMem_sigmaPrimes (hp : p.Prime) (hpM : p ∉ sigmaPrimes M)
    (hdvd : p ∣ Nat.card M) (S : Sylow p M) :
    ¬ normalizer (((S : Subgroup M).map M.subtype : Subgroup G) : Set G) ≤ M :=
  fun h => hpM (mem_sigmaPrimes_iff.2 ⟨hp, hdvd, S, h⟩)

theorem not_normalizer_le_of_notMem_sigmaPrimes [Finite G] (hp : p.Prime)
    (hpM : p ∉ sigmaPrimes M) (hdvd : p ∣ Nat.card M) (hPM : P ≤ M)
    (hPcard : Nat.card P = p ^ (Nat.card M).factorization p) :
    ¬ normalizer (P : Set G) ≤ M :=
  fun h => hpM ((mem_sigmaPrimes_iff_exists_subgroup hp).2 ⟨hdvd, P, hPM, hPcard, h⟩)

theorem centralizer_le_of_le_of_normalizer_le (hA₀A : A₀ ≤ A)
    (hNA₀ : normalizer (A₀ : Set G) ≤ M) : centralizer (A : Set G) ≤ M :=
  (Subgroup.centralizer_le (SetLike.coe_subset_coe.2 hA₀A)).trans
    ((Subgroup.centralizer_le_normalizer _).trans hNA₀)

theorem eq_of_isElementaryAbelian_of_le_of_centralizer_le [Finite G] (hp : p.Prime)
    (hAcard : Nat.card A = p ^ 2) (hCM : centralizer (A : Set G) ≤ M)
    (hrank : elementaryAbelianPRank p M = 2) {E : Subgroup G} (hE : IsElementaryAbelian p E)
    (hAE : A ≤ E) : E = A := by
  have hEM : E ≤ M := (hE.le_centralizer hAE).trans hCM
  obtain ⟨d, hd⟩ := hE.exists_natCard_eq_pow hp
  have hd2 : d ≤ 2 := hrank ▸ hE.le_elementaryAbelianPRank hp hd hEM
  refine (Subgroup.eq_of_le_of_card_ge hAE ?_).symm
  rw [hd, hAcard]
  exact Nat.pow_le_pow_right hp.pos hd2

theorem not_lt_of_isElementaryAbelian_of_centralizer_le [Finite G] (hp : p.Prime)
    (hAcard : Nat.card A = p ^ 2) (hCM : centralizer (A : Set G) ≤ M)
    (hrank : elementaryAbelianPRank p M = 2) {E : Subgroup G} (hE : IsElementaryAbelian p E) :
    ¬ A < E := fun hlt =>
  hlt.ne' (eq_of_isElementaryAbelian_of_le_of_centralizer_le hp hAcard hCM hrank hE hlt.le)

theorem maximal_isElementaryAbelian_of_centralizer_le [Finite G] (hp : p.Prime)
    (hAea : IsElementaryAbelian p A) (hAcard : Nat.card A = p ^ 2)
    (hCM : centralizer (A : Set G) ≤ M) (hrank : elementaryAbelianPRank p M = 2) :
    Maximal (IsElementaryAbelian p) A :=
  ⟨hAea, fun _ hE hAE =>
    (eq_of_isElementaryAbelian_of_le_of_centralizer_le hp hAcard hCM hrank hE hAE).le⟩

theorem exceptional_maximal_plane [Finite G] [IsSimpleGroup G] (hna : ¬ IsMulCommutative G)
    (hodd : Odd (Nat.card G)) (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable Y)
    (hM : IsCoatom M) (hp : p.Prime) (hpM : p ∉ sigmaPrimes M) (hA₀ : Nat.card A₀ = p)
    (hA₀A : A₀ ≤ A) (hAP : A ≤ P) (hPM : P ≤ M)
    (hPcard : Nat.card P = p ^ (Nat.card M).factorization p) (hAea : IsElementaryAbelian p A)
    (hAcard : Nat.card A = p ^ 2) (hNA₀ : normalizer (A₀ : Set G) ≤ M) :
    elementaryAbelianPRank p M = 2 ∧ ¬ normalizer (P : Set G) ≤ M ∧
      centralizer (A : Set G) ≤ M ∧
      ∀ E : Subgroup G, IsElementaryAbelian p E → ¬ A < E := by
  have hdvd : p ∣ Nat.card M := hA₀ ▸ Subgroup.card_dvd_of_le (hA₀A.trans (hAP.trans hPM))
  have hrank : elementaryAbelianPRank p M = 2 :=
    elementaryAbelianPRank_eq_two_of_notMem_sigmaPrimes hna hodd hsolv hM hp hpM hA₀ hNA₀
  have hCM : centralizer (A : Set G) ≤ M := centralizer_le_of_le_of_normalizer_le hA₀A hNA₀
  have hmax : Maximal (IsElementaryAbelian p) A :=
    maximal_isElementaryAbelian_of_centralizer_le hp hAea hAcard hCM hrank
  exact ⟨hrank, not_normalizer_le_of_notMem_sigmaPrimes hp hpM hdvd hPM hPcard, hCM,
    fun _ hE hlt => hlt.ne' (hmax.eq_of_ge hE hlt.le)⟩

theorem exceptional_maximal_plane_sylow [Finite G] [IsSimpleGroup G] (hna : ¬ IsMulCommutative G)
    (hodd : Odd (Nat.card G)) (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable Y)
    (hM : IsCoatom M) (hp : p.Prime) (hpM : p ∉ sigmaPrimes M) (hA₀ : Nat.card A₀ = p)
    (hA₀A : A₀ ≤ A) (S : Sylow p M) (hAP : A ≤ (S : Subgroup M).map M.subtype)
    (hAea : IsElementaryAbelian p A) (hAcard : Nat.card A = p ^ 2)
    (hNA₀ : normalizer (A₀ : Set G) ≤ M) :
    elementaryAbelianPRank p M = 2 ∧
      ¬ normalizer (((S : Subgroup M).map M.subtype : Subgroup G) : Set G) ≤ M ∧
      centralizer (A : Set G) ≤ M ∧ Maximal (IsElementaryAbelian p) A := by
  have hdvd : p ∣ Nat.card M :=
    hA₀ ▸ Subgroup.card_dvd_of_le (hA₀A.trans (hAP.trans (Subgroup.map_subtype_le _)))
  have hrank : elementaryAbelianPRank p M = 2 :=
    elementaryAbelianPRank_eq_two_of_notMem_sigmaPrimes hna hodd hsolv hM hp hpM hA₀ hNA₀
  have hCM : centralizer (A : Set G) ≤ M := centralizer_le_of_le_of_normalizer_le hA₀A hNA₀
  exact ⟨hrank, not_normalizer_sylow_le_of_notMem_sigmaPrimes hp hpM hdvd S, hCM,
    maximal_isElementaryAbelian_of_centralizer_le hp hAea hAcard hCM hrank⟩

theorem exceptional_maximal_plane_mulEquiv [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable Y) (hM : IsCoatom M) (hp : p.Prime)
    (hpM : p ∉ sigmaPrimes M) (hA₀ : Nat.card A₀ = p) (hA₀A : A₀ ≤ A) (hAP : A ≤ P) (hPM : P ≤ M)
    (hPcard : Nat.card P = p ^ (Nat.card M).factorization p)
    (hA : Nonempty (A ≃* (Fin 2 → Multiplicative (ZMod p))))
    (hNA₀ : normalizer (A₀ : Set G) ≤ M) :
    elementaryAbelianPRank p M = 2 ∧ ¬ normalizer (P : Set G) ≤ M ∧
      centralizer (A : Set G) ≤ M ∧
      ∀ E : Subgroup G, IsElementaryAbelian p E → ¬ A < E := by
  obtain ⟨e⟩ := hA
  exact exceptional_maximal_plane hna hodd hsolv hM hp hpM hA₀ hA₀A hAP hPM hPcard
    (isElementaryAbelian_of_nonempty_mulEquiv_pi ⟨e⟩)
    (by rw [Nat.card_congr e.toEquiv, card_pi_multiplicative_zmod]) hNA₀

end

end CFSG.FeitThompson

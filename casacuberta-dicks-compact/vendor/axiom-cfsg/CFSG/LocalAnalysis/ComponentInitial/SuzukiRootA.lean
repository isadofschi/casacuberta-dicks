/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentInitial/SuzukiRootA.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.KCore
public import CFSG.LieType.Ree.SuzukiLocalData
public import CFSG.LieType.Ree.SuzukiMatrixIdentities
public import CFSG.LieType.Ree.SuzukiUnipotentStructure
public import CFSG.LocalAnalysis.ComponentInitial.BinaryBilinearExtension
public import CFSG.LocalAnalysis.ComponentInitial.SuzukiTwoA
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.Positivity.Finset
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.LocalAnalysis.ComponentInitial

open CFSG.Blueprint CFSG.LieType.Ree

variable {a : ℕ} {K : Type} [Field K] [Module (ZMod 2) K]

@[expose] noncomputable def suzukiAToU [Finite K] (hK : Nat.card K = 2 ^ (2 * a + 1))
    (φ : K ≃+* K) (hφ : ∀ x, φ x = x ^ 2 ^ (a + 1)) : SuzukiA K φ →* suzukiU a K where
  toFun p := ⟨suzukiSElt a K p.fst (p.snd + p.fst ^ (2 ^ (a + 1) + 1)),
    suzukiSElt_mem_suzukiU a K _ _⟩
  map_one' := by
    refine Subtype.ext ?_
    change suzukiSElt a K 0 (0 + 0 ^ (2 ^ (a + 1) + 1)) = 1
    rw [zero_pow (Nat.succ_ne_zero _), add_zero, suzukiSElt_zero_zero hK]
  map_mul' p p' := by
    obtain ⟨h2, hadd, -⟩ := suzuki_frob_data a hK
    have key : ∀ x y z w : K, z + w + x * y ^ 2 ^ (a + 1) + (x + y) ^ (2 ^ (a + 1) + 1) =
        z + x ^ (2 ^ (a + 1) + 1) + (w + y ^ (2 ^ (a + 1) + 1)) + x ^ 2 ^ (a + 1) * y := by
      intro x y z w
      rw [pow_succ (x + y), hadd, pow_succ x, pow_succ y]
      linear_combination x * y ^ 2 ^ (a + 1) * h2
    refine Subtype.ext ?_
    change suzukiSElt a K (p.fst + p'.fst) (p.snd + p'.snd + p.fst * φ p'.fst +
        (p.fst + p'.fst) ^ (2 ^ (a + 1) + 1)) =
      suzukiSElt a K p.fst (p.snd + p.fst ^ (2 ^ (a + 1) + 1)) *
        suzukiSElt a K p'.fst (p'.snd + p'.fst ^ (2 ^ (a + 1) + 1))
    rw [suzukiSElt_mul hK, hφ, key]

theorem Suzuki_root_A_isomorphism [Finite K] (hK : Nat.card K = 2 ^ (2 * a + 1))
    (φ : K ≃+* K) (hφ : ∀ x, φ x = x ^ 2 ^ (a + 1)) :
    ∃ ι : suzukiU a K ≃* SuzukiA K φ,
      (∀ u v : K, ι ⟨suzukiSElt a K u v, suzukiSElt_mem_suzukiU a K u v⟩ =
        ⟨u, v + u ^ (2 ^ (a + 1) + 1)⟩) ∧
      (∀ x z : K, ((ι.symm ⟨x, z⟩ : suzukiU a K) : suzukiGroup a K) =
        suzukiSElt a K x (z + x ^ (2 ^ (a + 1) + 1))) ∧
      ∀ v : K, ι ⟨suzukiSElt a K 0 v, suzukiSElt_mem_suzukiU a K 0 v⟩ = ⟨0, v⟩ := by
  obtain ⟨h2, -, -⟩ := suzuki_frob_data a hK
  set ψ := suzukiAToU hK φ hφ with hψ
  have hψ_apply : ∀ x z, ((ψ ⟨x, z⟩ : suzukiU a K) : suzukiGroup a K) =
      suzukiSElt a K x (z + x ^ (2 ^ (a + 1) + 1)) := fun _ _ => rfl
  have hinj : Function.Injective ψ := by
    intro p p' h
    have h' := congrArg (fun g : suzukiU a K => (g : suzukiGroup a K)) h
    simp only [hψ_apply] at h'
    obtain ⟨h1, h3⟩ := suzukiSElt_inj.1 h'
    rw [h1] at h3
    exact BinExt.ext h1 (add_right_cancel h3)
  have hsurj : Function.Surjective ψ := by
    rintro ⟨g, hg⟩
    obtain ⟨u, v, rfl⟩ := (mem_suzukiU_iff hK).1 hg
    refine ⟨⟨u, v + u ^ (2 ^ (a + 1) + 1)⟩, Subtype.ext ?_⟩
    rw [hψ_apply]
    refine congrArg (suzukiSElt a K u) ?_
    linear_combination u ^ (2 ^ (a + 1) + 1) * h2
  set e := MulEquiv.ofBijective ψ ⟨hinj, hsurj⟩ with he
  have hι : ∀ u v : K, e.symm ⟨suzukiSElt a K u v, suzukiSElt_mem_suzukiU a K u v⟩ =
      ⟨u, v + u ^ (2 ^ (a + 1) + 1)⟩ := by
    intro u v
    rw [MulEquiv.symm_apply_eq]
    refine Subtype.ext ?_
    change _ = ((ψ ⟨u, v + u ^ (2 ^ (a + 1) + 1)⟩ : suzukiU a K) : suzukiGroup a K)
    rw [hψ_apply]
    refine congrArg (suzukiSElt a K u) ?_
    linear_combination -(u ^ (2 ^ (a + 1) + 1)) * h2
  refine ⟨e.symm, hι, fun x z => ?_, fun v => ?_⟩
  · rw [MulEquiv.symm_symm]
    exact hψ_apply x z
  · rw [hι, zero_pow (Nat.succ_ne_zero _), add_zero]

end CFSG.LocalAnalysis.ComponentInitial

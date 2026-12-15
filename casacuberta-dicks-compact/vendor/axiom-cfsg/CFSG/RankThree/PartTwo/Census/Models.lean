/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/PartTwo/Census/Models.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.RankThreeEvenDefs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.PGLModelDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.RankThree.PartTwo.Census

open CFSG.Assembly.RankThreeEven

variable {G : Type} [Group G]

theorem iiModel_of_projSU_five_two (e : G ≃* projSU 5 2 1) : IIModel G :=
  Or.inr (Or.inr (Or.inl (Or.inl ⟨e⟩)))

theorem iiModel_of_projSU_six_two (e : G ≃* projSU 6 2 1) : IIModel G :=
  Or.inr (Or.inr (Or.inl (Or.inr (Or.inl ⟨e⟩))))

theorem iiModel_of_projSL_six_two (e : G ≃* projSL 6 (GaloisField 2 1)) : IIModel G :=
  Or.inr (Or.inr (Or.inl (Or.inr (Or.inr (Or.inl ⟨e⟩)))))

theorem iiModel_of_projSL_seven_two (e : G ≃* projSL 7 (GaloisField 2 1)) : IIModel G :=
  Or.inr (Or.inr (Or.inl (Or.inr (Or.inr (Or.inr (Or.inl ⟨e⟩))))))

theorem iiModel_of_projSp_four_two (e : G ≃* projSp 4 (GaloisField 2 1)) : IIModel G :=
  Or.inr (Or.inr (Or.inl (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨e⟩)))))))

theorem iiModel_of_projOmegaPlus_four_two (e : G ≃* projOmegaPlus 4 (GaloisField 2 1)) :
    IIModel G :=
  Or.inr (Or.inr (Or.inl (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨e⟩))))))))

theorem iiModel_of_projOmegaMinus_three_two {b c : GaloisField 2 1}
    (hbc : ∀ s : GaloisField 2 1, s ^ 2 + b * s + c ≠ 0)
    (e : G ≃* projOmegaMinus 3 (GaloisField 2 1) b c) : IIModel G :=
  Or.inr (Or.inr (Or.inl (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr
    (Or.inl ⟨b, c, hbc, ⟨e⟩⟩)))))))))

theorem iiModel_of_projSL_four_four (e : G ≃* projSL 4 (GaloisField 2 2)) : IIModel G :=
  Or.inr (Or.inr (Or.inl (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr
    (Or.inl ⟨e⟩))))))))))

theorem iiModel_of_projSp_three_four (e : G ≃* projSp 3 (GaloisField 2 2)) : IIModel G :=
  Or.inr (Or.inr (Or.inl (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr
    (Or.inl ⟨e⟩)))))))))))

theorem iiModel_of_projSU_five_eight (e : G ≃* projSU 5 2 3) : IIModel G :=
  Or.inr (Or.inr (Or.inl (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr
    (Or.inr ⟨e⟩)))))))))))

end CFSG.RankThree.PartTwo.Census

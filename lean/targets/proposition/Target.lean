import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (G : Type) [Group G] [Fintype G],
    ∀ (H : Subgroup G) [Fintype H],
      IsMulCommutative H →
        ∃ A : Multiset H,
          A.card = Fintype.card G ∧
          (A.map (fun h : H => Abelianization.of (h : G))).prod = 1 ∧
          ¬ ∃ blocks : List (List H),
            (blocks.flatten : Multiset H) = A ∧
            blocks.length = Fintype.card G / Fintype.card H ∧
            ∀ block ∈ blocks, block.length = Fintype.card H ∧ block.prod = 1

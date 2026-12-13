import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  classical
  intro claimed
  let G := Multiplicative (ZMod 2)
  let H : Subgroup G := ⊤
  obtain ⟨entries, hlength, hprojected, noPartition⟩ :=
    claimed G H (by infer_instance)
  have hcards : Fintype.card H = Fintype.card G :=
    Fintype.card_congr (Subgroup.topEquiv (G := G)).toEquiv
  let recover : Abelianization G →* G := Abelianization.lift (MonoidHom.id G)
  have hproduct : entries.prod = 1 := by
    apply Subtype.ext
    change H.subtype entries.prod = 1
    simpa [map_multiset_prod, Multiset.map_map, Function.comp_def, recover] using
      congrArg recover hprojected
  apply noPartition
  refine ⟨[entries.toList], by simp, ?_, ?_⟩
  · rw [hcards, Nat.div_self Fintype.card_pos]
    rfl
  · intro block hblock
    simp only [List.mem_singleton] at hblock
    subst block
    exact ⟨by simpa [hcards] using hlength, by simpa using hproduct⟩

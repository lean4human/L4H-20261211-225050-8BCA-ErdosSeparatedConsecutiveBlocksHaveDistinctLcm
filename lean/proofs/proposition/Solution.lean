import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have leftLcm : erdosConsecutiveBlockLcm 4 3 = 210 := by decide
  have rightLcm : erdosConsecutiveBlockLcm 13 2 = 210 := by decide
  exact h 4 13 3 2 (by decide) (by decide) (by decide) (by decide) (by decide)
    (leftLcm.trans rightLcm.symm)

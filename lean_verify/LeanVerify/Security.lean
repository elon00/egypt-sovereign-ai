import LeanVerify.Invariants
namespace LeanVerify
theorem egypt_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : egypt_sovereign_aiExecute st n c sig = none := by
  simp [egypt_sovereign_aiExecute, hP]

theorem egypt_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    egypt_sovereign_aiExecute st n c false = none := by
  simp [egypt_sovereign_aiExecute]

theorem egypt_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : egypt_sovereign_aiExecute st n c sig = none := by
  unfold egypt_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify

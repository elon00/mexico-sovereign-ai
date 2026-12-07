import LeanVerify.Invariants
namespace LeanVerify
theorem mexico_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : mexico_sovereign_aiExecute st n c sig = none := by
  simp [mexico_sovereign_aiExecute, hP]

theorem mexico_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    mexico_sovereign_aiExecute st n c false = none := by
  simp [mexico_sovereign_aiExecute]

theorem mexico_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : mexico_sovereign_aiExecute st n c sig = none := by
  unfold mexico_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify

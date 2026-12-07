import LeanVerify.Invariants
namespace LeanVerify
theorem timor_leste_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : timor_leste_sovereign_aiExecute st n c sig = none := by
  simp [timor_leste_sovereign_aiExecute, hP]

theorem timor_leste_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    timor_leste_sovereign_aiExecute st n c false = none := by
  simp [timor_leste_sovereign_aiExecute]

theorem timor_leste_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : timor_leste_sovereign_aiExecute st n c sig = none := by
  unfold timor_leste_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify

import LeanVerify.Invariants
namespace LeanVerify
theorem tradebridge_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : tradebridge_aiExecute st n c sig = none := by
  simp [tradebridge_aiExecute, hP]

theorem tradebridge_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    tradebridge_aiExecute st n c false = none := by
  simp [tradebridge_aiExecute]

theorem tradebridge_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : tradebridge_aiExecute st n c sig = none := by
  unfold tradebridge_aiExecute
  rw [hSeen]
  simp
end LeanVerify

import LeanVerify.Invariants
namespace LeanVerify
theorem donald_knuth_ai_curve_price_nonzero (supply : Nat) :
    donald_knuth_aiCurvePrice supply > 0 := by
  unfold donald_knuth_aiCurvePrice donald_knuth_aiInitialPrice
  omega

theorem donald_knuth_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : donald_knuth_aiDisburse st caller amt = none := by
  simp [donald_knuth_aiDisburse, hAuth]

theorem donald_knuth_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : donald_knuth_aiDisburse st caller amt = none := by
  unfold donald_knuth_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify

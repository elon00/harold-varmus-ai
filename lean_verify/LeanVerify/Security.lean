import LeanVerify.Invariants
namespace LeanVerify
theorem harold_varmus_ai_curve_price_nonzero (supply : Nat) :
    harold_varmus_aiCurvePrice supply > 0 := by
  unfold harold_varmus_aiCurvePrice harold_varmus_aiInitialPrice
  omega

theorem harold_varmus_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : harold_varmus_aiDisburse st caller amt = none := by
  simp [harold_varmus_aiDisburse, hAuth]

theorem harold_varmus_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : harold_varmus_aiDisburse st caller amt = none := by
  unfold harold_varmus_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify

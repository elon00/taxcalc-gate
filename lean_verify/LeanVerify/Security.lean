import LeanVerify.Invariants
namespace LeanVerify
theorem taxcalc_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : taxcalc_gateMint st amt val = none := by
  simp [taxcalc_gateMint, hLock]

theorem taxcalc_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * taxcalc_gateUnitCostWei) : taxcalc_gateMint st amt val = none := by
  unfold taxcalc_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem taxcalc_gate_zero_owner_rejected (st : ContractState) :
    taxcalc_gateAcceptOwner st 0 = none := by
  simp [taxcalc_gateAcceptOwner]
end LeanVerify

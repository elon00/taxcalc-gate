import LeanVerify.Correctness
namespace LeanVerify
def taxcalc_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (taxcalc_gateMint taxcalc_gateInit 2 (2 * taxcalc_gateUnitCostWei)).isSome = true := by decide
example : taxcalc_gateMint { taxcalc_gateInit with locked := 2 } 1 taxcalc_gateUnitCostWei = none := by decide
example : taxcalc_gateAcceptOwner taxcalc_gateInit 0 = none := by decide
end LeanVerify

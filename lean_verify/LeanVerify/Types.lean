-- Grounded in taxcalc-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def taxcalc_gateUnitCostWei : Nat := 100000
def taxcalc_gateMaxCap : Nat := 10000
def taxcalc_gateDecimals : Nat := 18
inductive TaxcalcGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

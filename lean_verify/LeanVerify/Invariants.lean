import LeanVerify.Transitions
namespace LeanVerify
def taxcalc_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= taxcalc_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

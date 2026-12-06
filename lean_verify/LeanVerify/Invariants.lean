import LeanVerify.Transitions
namespace LeanVerify
def spin_foam_validator_netSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spin_foam_validator_netMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

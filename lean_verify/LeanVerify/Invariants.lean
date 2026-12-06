import LeanVerify.Transitions
namespace LeanVerify
def seergate_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= seergate_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

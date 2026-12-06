import LeanVerify.Transitions
namespace LeanVerify
def torx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= torx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def intelleSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= intelleMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

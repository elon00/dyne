import LeanVerify.Transitions
namespace LeanVerify
def dyneSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dyneMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

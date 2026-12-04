import LeanVerify.Transitions
namespace LeanVerify
def reviveSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= reviveMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

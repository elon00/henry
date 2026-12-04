import LeanVerify.Transitions
namespace LeanVerify
def henrySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= henryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

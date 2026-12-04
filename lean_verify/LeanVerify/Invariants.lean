import LeanVerify.Transitions
namespace LeanVerify
def badgexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= badgexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

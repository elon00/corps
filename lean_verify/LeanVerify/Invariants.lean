import LeanVerify.Transitions
namespace LeanVerify
def corpsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= corpsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

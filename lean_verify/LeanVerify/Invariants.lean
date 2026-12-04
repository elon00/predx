import LeanVerify.Transitions
namespace LeanVerify
def predxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= predxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

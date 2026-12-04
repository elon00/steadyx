import LeanVerify.Transitions
namespace LeanVerify
def steadyxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= steadyxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

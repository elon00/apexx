import LeanVerify.Transitions
namespace LeanVerify
def apexxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= apexxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

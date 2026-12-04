import LeanVerify.Transitions
namespace LeanVerify
def blankSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= blankMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

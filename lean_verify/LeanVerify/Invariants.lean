import LeanVerify.Transitions
namespace LeanVerify
def boostxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= boostxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def glintSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= glintMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

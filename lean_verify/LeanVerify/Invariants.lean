import LeanVerify.Transitions
namespace LeanVerify
def plonkySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= plonkyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def veilxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= veilxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

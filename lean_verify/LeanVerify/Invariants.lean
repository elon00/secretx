import LeanVerify.Transitions
namespace LeanVerify
def secretxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= secretxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

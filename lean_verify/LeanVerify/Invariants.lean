import LeanVerify.Transitions
namespace LeanVerify
def originSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= originMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

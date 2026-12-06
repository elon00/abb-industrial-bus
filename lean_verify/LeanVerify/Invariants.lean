import LeanVerify.Transitions
namespace LeanVerify
def abb_industrial_busSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= abb_industrial_busMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

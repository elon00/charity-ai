import LeanVerify.Transitions
namespace LeanVerify
def charity_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= charity_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

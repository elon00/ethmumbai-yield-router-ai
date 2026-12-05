import LeanVerify.Transitions
namespace LeanVerify
def ethmumbai_yield_router_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ethmumbai_yield_router_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

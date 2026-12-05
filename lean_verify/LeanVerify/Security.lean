import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_yield_router_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_yield_router_aiMint st amt val = none := by
  simp [ethmumbai_yield_router_aiMint, hLock]

theorem ethmumbai_yield_router_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_yield_router_aiUnitCostWei) : ethmumbai_yield_router_aiMint st amt val = none := by
  unfold ethmumbai_yield_router_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_yield_router_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_yield_router_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_yield_router_aiAcceptOwner]
end LeanVerify

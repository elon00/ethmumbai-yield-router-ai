import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_yield_router_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_yield_router_aiMint ethmumbai_yield_router_aiInit 2 (2 * ethmumbai_yield_router_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_yield_router_aiMint { ethmumbai_yield_router_aiInit with locked := 2 } 1 ethmumbai_yield_router_aiUnitCostWei = none := by decide
example : ethmumbai_yield_router_aiAcceptOwner ethmumbai_yield_router_aiInit 0 = none := by decide
end LeanVerify

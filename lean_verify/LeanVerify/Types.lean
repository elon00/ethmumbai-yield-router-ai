-- Grounded in ethmumbai-yield-router-ai (contracts/EMYIELDProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ethmumbai_yield_router_aiUnitCostWei : Nat := 100000
def ethmumbai_yield_router_aiMaxCap : Nat := 10000
def ethmumbai_yield_router_aiDecimals : Nat := 9
inductive EthmumbaiYieldRouterAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

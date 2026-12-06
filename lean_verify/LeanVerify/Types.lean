-- Grounded in charity-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def charity_aiUnitCostWei : Nat := 1
def charity_aiMaxCap : Nat := 10000
def charity_aiDecimals : Nat := 9
inductive CharityAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

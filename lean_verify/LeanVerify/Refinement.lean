import LeanVerify.Correctness
namespace LeanVerify
def charity_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (charity_aiMint charity_aiInit 2 (2 * charity_aiUnitCostWei)).isSome = true := by decide
example : charity_aiMint { charity_aiInit with locked := 2 } 1 charity_aiUnitCostWei = none := by decide
example : charity_aiAcceptOwner charity_aiInit 0 = none := by decide
end LeanVerify

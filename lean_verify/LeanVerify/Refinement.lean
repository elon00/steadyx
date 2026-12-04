import LeanVerify.Correctness
namespace LeanVerify
def steadyxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (steadyxMint steadyxInit 2 (2 * steadyxUnitCostWei)).isSome = true := by decide
example : steadyxMint { steadyxInit with locked := 2 } 1 steadyxUnitCostWei = none := by decide
example : steadyxAcceptOwner steadyxInit 0 = none := by decide
end LeanVerify

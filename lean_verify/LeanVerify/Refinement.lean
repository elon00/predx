import LeanVerify.Correctness
namespace LeanVerify
def predxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (predxMint predxInit 2 (2 * predxUnitCostWei)).isSome = true := by decide
example : predxMint { predxInit with locked := 2 } 1 predxUnitCostWei = none := by decide
example : predxAcceptOwner predxInit 0 = none := by decide
end LeanVerify

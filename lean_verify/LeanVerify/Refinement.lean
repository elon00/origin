import LeanVerify.Correctness
namespace LeanVerify
def originInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (originMint originInit 2 (2 * originUnitCostWei)).isSome = true := by decide
example : originMint { originInit with locked := 2 } 1 originUnitCostWei = none := by decide
example : originAcceptOwner originInit 0 = none := by decide
end LeanVerify

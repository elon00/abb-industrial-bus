import LeanVerify.Correctness
namespace LeanVerify
def abb_industrial_busInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (abb_industrial_busMint abb_industrial_busInit 2 (2 * abb_industrial_busUnitCostWei)).isSome = true := by decide
example : abb_industrial_busMint { abb_industrial_busInit with locked := 2 } 1 abb_industrial_busUnitCostWei = none := by decide
example : abb_industrial_busAcceptOwner abb_industrial_busInit 0 = none := by decide
end LeanVerify

import LeanVerify.Correctness
namespace LeanVerify
def solcx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (solcx_lensMint solcx_lensInit 2 (2 * solcx_lensUnitCostWei)).isSome = true := by decide
example : solcx_lensMint { solcx_lensInit with locked := 2 } 1 solcx_lensUnitCostWei = none := by decide
example : solcx_lensAcceptOwner solcx_lensInit 0 = none := by decide
end LeanVerify

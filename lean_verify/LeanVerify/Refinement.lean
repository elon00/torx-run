import LeanVerify.Correctness
namespace LeanVerify
def torx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (torx_runMint torx_runInit 2 (2 * torx_runUnitCostWei)).isSome = true := by decide
example : torx_runMint { torx_runInit with locked := 2 } 1 torx_runUnitCostWei = none := by decide
example : torx_runAcceptOwner torx_runInit 0 = none := by decide
end LeanVerify

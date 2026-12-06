import LeanVerify.Correctness
namespace LeanVerify
def seergate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (seergate_runMint seergate_runInit 2 (2 * seergate_runUnitCostWei)).isSome = true := by decide
example : seergate_runMint { seergate_runInit with locked := 2 } 1 seergate_runUnitCostWei = none := by decide
example : seergate_runAcceptOwner seergate_runInit 0 = none := by decide
end LeanVerify

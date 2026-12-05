import LeanVerify.Correctness
namespace LeanVerify
def delphi_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (delphi_runMint delphi_runInit 2 (2 * delphi_runUnitCostWei)).isSome = true := by decide
example : delphi_runMint { delphi_runInit with locked := 2 } 1 delphi_runUnitCostWei = none := by decide
example : delphi_runAcceptOwner delphi_runInit 0 = none := by decide
end LeanVerify

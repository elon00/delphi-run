-- Grounded in delphi-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def delphi_runUnitCostWei : Nat := 100000
def delphi_runMaxCap : Nat := 10000
def delphi_runDecimals : Nat := 18
inductive DelphiRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

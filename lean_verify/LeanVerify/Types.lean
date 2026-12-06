-- Grounded in seergate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def seergate_runUnitCostWei : Nat := 100000
def seergate_runMaxCap : Nat := 10000
def seergate_runDecimals : Nat := 18
inductive SeergateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

-- Grounded in torx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def torx_runUnitCostWei : Nat := 100000
def torx_runMaxCap : Nat := 10000
def torx_runDecimals : Nat := 18
inductive TorxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

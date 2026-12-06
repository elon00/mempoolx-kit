-- Grounded in mempoolx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mempoolx_kitUnitCostWei : Nat := 100000
def mempoolx_kitMaxCap : Nat := 10000
def mempoolx_kitDecimals : Nat := 18
inductive MempoolxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

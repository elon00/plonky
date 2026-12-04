-- Grounded in plonky (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def plonkyUnitCostWei : Nat := 100000
def plonkyMaxCap : Nat := 10000
def plonkyDecimals : Nat := 18
inductive PlonkyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

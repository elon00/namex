-- Grounded in namex (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def namexUnitCostWei : Nat := 100000
def namexMaxCap : Nat := 10000
def namexDecimals : Nat := 18
inductive NamexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

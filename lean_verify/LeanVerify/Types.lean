-- Grounded in badgex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def badgexUnitCostWei : Nat := 1
def badgexMaxCap : Nat := 10000
def badgexDecimals : Nat := 9
inductive BadgexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

-- Grounded in corps (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def corpsUnitCostWei : Nat := 1
def corpsMaxCap : Nat := 10000
def corpsDecimals : Nat := 9
inductive CorpsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

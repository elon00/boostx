-- Grounded in boostx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def boostxUnitCostWei : Nat := 1
def boostxMaxCap : Nat := 10000
def boostxDecimals : Nat := 9
inductive BoostxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

-- Grounded in intelle (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def intelleUnitCostWei : Nat := 1
def intelleMaxCap : Nat := 10000
def intelleDecimals : Nat := 9
inductive IntelleErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

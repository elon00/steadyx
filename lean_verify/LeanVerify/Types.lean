-- Grounded in steadyx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def steadyxUnitCostWei : Nat := 1
def steadyxMaxCap : Nat := 10000
def steadyxDecimals : Nat := 9
inductive SteadyxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

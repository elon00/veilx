-- Grounded in veilx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def veilxUnitCostWei : Nat := 1
def veilxMaxCap : Nat := 10000
def veilxDecimals : Nat := 9
inductive VeilxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

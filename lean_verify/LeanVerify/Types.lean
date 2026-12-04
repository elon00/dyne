-- Grounded in dyne (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dyneUnitCostWei : Nat := 1
def dyneMaxCap : Nat := 10000
def dyneDecimals : Nat := 9
inductive DyneErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

-- Grounded in apexx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def apexxUnitCostWei : Nat := 1
def apexxMaxCap : Nat := 10000
def apexxDecimals : Nat := 9
inductive ApexxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

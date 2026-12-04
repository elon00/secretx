-- Grounded in secretx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def secretxUnitCostWei : Nat := 1
def secretxMaxCap : Nat := 10000
def secretxDecimals : Nat := 9
inductive SecretxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

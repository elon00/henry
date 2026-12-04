-- Grounded in henry (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def henryUnitCostWei : Nat := 1
def henryMaxCap : Nat := 10000
def henryDecimals : Nat := 9
inductive HenryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

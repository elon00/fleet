-- Grounded in fleet (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fleetUnitCostWei : Nat := 1
def fleetMaxCap : Nat := 10000
def fleetDecimals : Nat := 9
inductive FleetErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

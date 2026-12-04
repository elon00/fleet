import LeanVerify.Correctness
namespace LeanVerify
def fleetInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fleetMint fleetInit 2 (2 * fleetUnitCostWei)).isSome = true := by decide
example : fleetMint { fleetInit with locked := 2 } 1 fleetUnitCostWei = none := by decide
example : fleetAcceptOwner fleetInit 0 = none := by decide
end LeanVerify

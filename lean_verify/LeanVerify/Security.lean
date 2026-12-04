import LeanVerify.Invariants
namespace LeanVerify
theorem fleet_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fleetMint st amt val = none := by
  simp [fleetMint, hLock]

theorem fleet_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fleetUnitCostWei) : fleetMint st amt val = none := by
  unfold fleetMint
  simp [Nat.not_le_of_lt hUnder]

theorem fleet_zero_owner_rejected (st : ContractState) :
    fleetAcceptOwner st 0 = none := by
  simp [fleetAcceptOwner]
end LeanVerify

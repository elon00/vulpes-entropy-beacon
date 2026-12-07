import LeanVerify.Invariants
namespace LeanVerify
theorem vulpes_entropy_beacon_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vulpes_entropy_beaconMint st amt val = none := by
  simp [vulpes_entropy_beaconMint, hLock]

theorem vulpes_entropy_beacon_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vulpes_entropy_beaconUnitCostWei) : vulpes_entropy_beaconMint st amt val = none := by
  unfold vulpes_entropy_beaconMint
  simp [Nat.not_le_of_lt hUnder]

theorem vulpes_entropy_beacon_zero_owner_rejected (st : ContractState) :
    vulpes_entropy_beaconAcceptOwner st 0 = none := by
  simp [vulpes_entropy_beaconAcceptOwner]
end LeanVerify

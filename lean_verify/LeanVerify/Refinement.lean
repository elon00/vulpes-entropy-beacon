import LeanVerify.Correctness
namespace LeanVerify
def vulpes_entropy_beaconInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vulpes_entropy_beaconMint vulpes_entropy_beaconInit 2 (2 * vulpes_entropy_beaconUnitCostWei)).isSome = true := by decide
example : vulpes_entropy_beaconMint { vulpes_entropy_beaconInit with locked := 2 } 1 vulpes_entropy_beaconUnitCostWei = none := by decide
example : vulpes_entropy_beaconAcceptOwner vulpes_entropy_beaconInit 0 = none := by decide
end LeanVerify

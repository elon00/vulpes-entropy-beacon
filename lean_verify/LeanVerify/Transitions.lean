import LeanVerify.State
namespace LeanVerify
def vulpes_entropy_beaconMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * vulpes_entropy_beaconUnitCostWei then none
  else if st.totalSupply + amount > vulpes_entropy_beaconMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def vulpes_entropy_beaconAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify

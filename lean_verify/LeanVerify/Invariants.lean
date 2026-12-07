import LeanVerify.Transitions
namespace LeanVerify
def vulpes_entropy_beaconSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vulpes_entropy_beaconMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

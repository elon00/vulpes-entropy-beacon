-- Grounded in vulpes-entropy-beacon (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def vulpes_entropy_beaconUnitCostWei : Nat := 100000
def vulpes_entropy_beaconMaxCap : Nat := 10000
def vulpes_entropy_beaconDecimals : Nat := 18
inductive VulpesEntropyBeaconErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

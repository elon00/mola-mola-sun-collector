-- Grounded in mola-mola-sun-collector (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mola_mola_sun_collectorUnitCostWei : Nat := 100000
def mola_mola_sun_collectorMaxCap : Nat := 10000
def mola_mola_sun_collectorDecimals : Nat := 18
inductive MolaMolaSunCollectorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

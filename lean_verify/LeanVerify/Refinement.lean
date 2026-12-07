import LeanVerify.Correctness
namespace LeanVerify
def mola_mola_sun_collectorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mola_mola_sun_collectorMint mola_mola_sun_collectorInit 2 (2 * mola_mola_sun_collectorUnitCostWei)).isSome = true := by decide
example : mola_mola_sun_collectorMint { mola_mola_sun_collectorInit with locked := 2 } 1 mola_mola_sun_collectorUnitCostWei = none := by decide
example : mola_mola_sun_collectorAcceptOwner mola_mola_sun_collectorInit 0 = none := by decide
end LeanVerify

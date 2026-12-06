import LeanVerify.Invariants
namespace LeanVerify
theorem mola_mola_sun_collector_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mola_mola_sun_collectorMint st amt val = none := by
  simp [mola_mola_sun_collectorMint, hLock]

theorem mola_mola_sun_collector_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mola_mola_sun_collectorUnitCostWei) : mola_mola_sun_collectorMint st amt val = none := by
  unfold mola_mola_sun_collectorMint
  simp [Nat.not_le_of_lt hUnder]

theorem mola_mola_sun_collector_zero_owner_rejected (st : ContractState) :
    mola_mola_sun_collectorAcceptOwner st 0 = none := by
  simp [mola_mola_sun_collectorAcceptOwner]
end LeanVerify

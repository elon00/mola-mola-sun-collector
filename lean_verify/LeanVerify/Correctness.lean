import LeanVerify.Security
namespace LeanVerify
theorem mola_mola_sun_collector_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : mola_mola_sun_collectorMint st amt val = some st') :
    st'.totalSupply <= mola_mola_sun_collectorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold mola_mola_sun_collectorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem mola_mola_sun_collector_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : mola_mola_sun_collectorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold mola_mola_sun_collectorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify

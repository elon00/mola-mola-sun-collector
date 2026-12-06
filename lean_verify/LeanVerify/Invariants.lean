import LeanVerify.Transitions
namespace LeanVerify
def mola_mola_sun_collectorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mola_mola_sun_collectorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

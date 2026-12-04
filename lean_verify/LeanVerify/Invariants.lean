import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_amm_sdkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_amm_sdkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

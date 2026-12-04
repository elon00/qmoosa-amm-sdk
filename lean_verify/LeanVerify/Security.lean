import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_amm_sdk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_amm_sdkMint st amt val = none := by
  simp [qmoosa_amm_sdkMint, hLock]

theorem qmoosa_amm_sdk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_amm_sdkUnitCostWei) : qmoosa_amm_sdkMint st amt val = none := by
  unfold qmoosa_amm_sdkMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_amm_sdk_zero_owner_rejected (st : ContractState) :
    qmoosa_amm_sdkAcceptOwner st 0 = none := by
  simp [qmoosa_amm_sdkAcceptOwner]
end LeanVerify

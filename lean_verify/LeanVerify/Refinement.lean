import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_amm_sdkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_amm_sdkMint qmoosa_amm_sdkInit 2 (2 * qmoosa_amm_sdkUnitCostWei)).isSome = true := by decide
example : qmoosa_amm_sdkMint { qmoosa_amm_sdkInit with locked := 2 } 1 qmoosa_amm_sdkUnitCostWei = none := by decide
example : qmoosa_amm_sdkAcceptOwner qmoosa_amm_sdkInit 0 = none := by decide
end LeanVerify

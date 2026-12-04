-- Grounded in qmoosa-amm-sdk (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_amm_sdkUnitCostWei : Nat := 100000
def qmoosa_amm_sdkMaxCap : Nat := 10000
def qmoosa_amm_sdkDecimals : Nat := 18
inductive QmoosaAmmSdkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

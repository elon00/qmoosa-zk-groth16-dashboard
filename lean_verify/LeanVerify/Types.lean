-- Grounded in qmoosa-zk-groth16-dashboard (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, tests/reality_check_harness.py)
namespace LeanVerify
def qmoosa_zk_groth16_dashboardUnitCostWei : Nat := 100000
def qmoosa_zk_groth16_dashboardMaxCap : Nat := 10000
def qmoosa_zk_groth16_dashboardDecimals : Nat := 18
inductive QmoosaZkGroth16DashboardErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

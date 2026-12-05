import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_zk_groth16_dashboardInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_zk_groth16_dashboardMint qmoosa_zk_groth16_dashboardInit 2 (2 * qmoosa_zk_groth16_dashboardUnitCostWei)).isSome = true := by decide
example : qmoosa_zk_groth16_dashboardMint { qmoosa_zk_groth16_dashboardInit with locked := 2 } 1 qmoosa_zk_groth16_dashboardUnitCostWei = none := by decide
example : qmoosa_zk_groth16_dashboardAcceptOwner qmoosa_zk_groth16_dashboardInit 0 = none := by decide
end LeanVerify

import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_zk_groth16_dashboard_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_zk_groth16_dashboardMint st amt val = none := by
  simp [qmoosa_zk_groth16_dashboardMint, hLock]

theorem qmoosa_zk_groth16_dashboard_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_zk_groth16_dashboardUnitCostWei) : qmoosa_zk_groth16_dashboardMint st amt val = none := by
  unfold qmoosa_zk_groth16_dashboardMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_zk_groth16_dashboard_zero_owner_rejected (st : ContractState) :
    qmoosa_zk_groth16_dashboardAcceptOwner st 0 = none := by
  simp [qmoosa_zk_groth16_dashboardAcceptOwner]
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_zk_groth16_dashboardSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_zk_groth16_dashboardMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

import LeanVerify.Transitions
namespace LeanVerify
def timor_leste_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= timor_leste_sovereign_aiQuotaCap
end LeanVerify

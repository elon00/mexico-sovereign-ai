import LeanVerify.Transitions
namespace LeanVerify
def mexico_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= mexico_sovereign_aiQuotaCap
end LeanVerify

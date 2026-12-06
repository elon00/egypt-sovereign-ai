import LeanVerify.Transitions
namespace LeanVerify
def egypt_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= egypt_sovereign_aiQuotaCap
end LeanVerify

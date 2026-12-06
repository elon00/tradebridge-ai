import LeanVerify.Transitions
namespace LeanVerify
def tradebridge_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= tradebridge_aiQuotaCap
end LeanVerify

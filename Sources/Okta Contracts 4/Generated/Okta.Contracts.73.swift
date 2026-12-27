public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Okta_Types

extension OktaContracts4.Api.V1.Policies.Rules.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activate: Activate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(policyId: String, ruleId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Lifecycle.Activate: HTTP.Interface {}

extension OktaContracts4.Api.V1.Policies.Rules.Lifecycle.Activate.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/policies"
        \.policyId
        "rules"
        \.ruleId
        "lifecycle/activate"
    }
}

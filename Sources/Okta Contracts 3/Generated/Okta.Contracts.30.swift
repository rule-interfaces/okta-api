public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Okta_Types

extension OktaContracts3.Api.V1.Groups.Rules.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activate: Activate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(groupRuleId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Rules.Lifecycle.Activate: HTTP.Interface {}

extension OktaContracts3.Api.V1.Groups.Rules.Lifecycle.Activate.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/groups/rules"
        \.groupRuleId
        "lifecycle/activate"
    }
}

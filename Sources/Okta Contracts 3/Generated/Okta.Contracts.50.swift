public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts3.Api.V1.Iam.Governance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OptIn: OptIn.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.OptInStatusResponse
            func callAsFunction() async throws(Okta.Failure) -> Okta.OptInStatusResponse
        }
    }
}

extension OktaContracts3.Api.V1.Iam.Governance.OptIn: HTTP.Interface {}

extension OktaContracts3.Api.V1.Iam.Governance.OptIn.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/governance/optIn"
    }
}

extension OktaContracts3.Api.V1.Iam.Governance.OptIn.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/iam/governance/optIn"
    }
}

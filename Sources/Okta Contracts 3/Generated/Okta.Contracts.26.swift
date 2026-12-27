public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts3.Api.V1.Features {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dependencies: Dependencies.Interface, Sendable {
        public protocol Interface {
            func list(featureId: String) async throws(Okta.Failure) -> [Okta.Feature]
        }
    }
}

extension OktaContracts3.Api.V1.Features.Dependencies: HTTP.Interface {}

extension OktaContracts3.Api.V1.Features.Dependencies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/features"
        \.featureId
        "dependencies"
    }
}

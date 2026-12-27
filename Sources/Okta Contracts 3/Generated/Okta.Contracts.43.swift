public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_1

extension OktaContracts3.Api.V1.HookKeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Public: Public.Interface, Sendable {
        public protocol Interface {
            func get(keyId: String) async throws(Okta.Failure) -> Okta.Embedded
        }
    }
}

extension OktaContracts3.Api.V1.HookKeys.Public: HTTP.Interface {}

extension OktaContracts3.Api.V1.HookKeys.Public.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/hook-keys/public"
        \.keyId
    }
}

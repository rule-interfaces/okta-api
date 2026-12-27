public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Okta_Types

extension OktaContracts5.Api.V1.Users.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unsuspend: Unsuspend.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(userId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Users.Lifecycle.Unsuspend: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Lifecycle.Unsuspend.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "lifecycle/unsuspend"
    }
}

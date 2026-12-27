public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types

extension OktaContracts5.Api.V1.Users.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExpirePassword: ExpirePassword.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(userId: String) async throws(Okta.Failure) -> Okta.User
        }
    }
}

extension OktaContracts5.Api.V1.Users.Lifecycle.ExpirePassword: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Lifecycle.ExpirePassword.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "lifecycle/expire_password"
    }
}

public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts5.Api.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func list(userId: String) async throws(Okta.Failure) -> [Okta.Subscription]
            func get(userId: String, notificationType: String) async throws(Okta.Failure) -> Okta.Subscription
            func subscribe(userId: String, notificationType: String) async throws(Okta.Failure)
            func unsubscribe(userId: String, notificationType: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Users.Subscriptions: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Subscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "subscriptions"
    }
}

extension OktaContracts5.Api.V1.Users.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "subscriptions"
        \.notificationType
    }
}

extension OktaContracts5.Api.V1.Users.Subscriptions.Subscribe: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "subscriptions"
        \.notificationType
        "subscribe"
    }
}

extension OktaContracts5.Api.V1.Users.Subscriptions.Unsubscribe: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "subscriptions"
        \.notificationType
        "unsubscribe"
    }
}

public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts5.Api.V1.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func list(roleRef: String) async throws(Okta.Failure) -> [Okta.Subscription]
            func get(roleRef: String, notificationType: String) async throws(Okta.Failure) -> Okta.Subscription
            func subscribe(roleRef: String, notificationType: String) async throws(Okta.Failure)
            func unsubscribe(roleRef: String, notificationType: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Roles.Subscriptions: HTTP.Interface {}

extension OktaContracts5.Api.V1.Roles.Subscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/roles"
        \.roleRef
        "subscriptions"
    }
}

extension OktaContracts5.Api.V1.Roles.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/roles"
        \.roleRef
        "subscriptions"
        \.notificationType
    }
}

extension OktaContracts5.Api.V1.Roles.Subscriptions.Subscribe: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/roles"
        \.roleRef
        "subscriptions"
        \.notificationType
        "subscribe"
    }
}

extension OktaContracts5.Api.V1.Roles.Subscriptions.Unsubscribe: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/roles"
        \.roleRef
        "subscriptions"
        \.notificationType
        "unsubscribe"
    }
}

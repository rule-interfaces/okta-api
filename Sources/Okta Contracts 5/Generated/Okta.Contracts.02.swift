import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts5.Api.V1.RateLimitSettings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AdminNotifications: AdminNotifications.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.RateLimitAdminNotifications
            func replace(_ request: OktaContracts5.Api.V1.RateLimitSettings.AdminNotifications.Request.Replace) async throws(Okta.Failure) -> Okta.RateLimitAdminNotifications
        }
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.AdminNotifications: HTTP.Interface {}

extension OktaContracts5.Api.V1.RateLimitSettings.AdminNotifications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/rate-limit-settings/admin-notifications"
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.AdminNotifications.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/rate-limit-settings/admin-notifications"
        HTTP.Body.json(OktaContracts5.Api.V1.RateLimitSettings.AdminNotifications.Request.Replace.self)
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.AdminNotifications {
    public enum Request {}
}

extension OktaContracts5.Api.V1.RateLimitSettings.AdminNotifications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("notificationsEnabled")
        public var notificationsEnabled: Bool

        public init(notificationsEnabled: Bool) {
            self.notificationsEnabled = notificationsEnabled
        }
    }
}

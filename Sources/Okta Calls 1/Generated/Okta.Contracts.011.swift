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

extension OktaContracts.API.AttackProtection.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserLockoutSettings: UserLockoutSettings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.UserLockoutSettings
            func replace(_ request: OktaContracts.API.AttackProtection.Api.V1.UserLockoutSettings.Request.Replace) async throws(Okta.Failure) -> Okta.UserLockoutSettings
        }
    }
}

extension OktaContracts.API.AttackProtection.Api.V1.UserLockoutSettings: HTTP.Interface {}

extension OktaContracts.API.AttackProtection.Api.V1.UserLockoutSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "attack-protection/api/v1/user-lockout-settings"
    }
}

extension OktaContracts.API.AttackProtection.Api.V1.UserLockoutSettings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "attack-protection/api/v1/user-lockout-settings"
        HTTP.Body.json(OktaContracts.API.AttackProtection.Api.V1.UserLockoutSettings.Request.Replace.self)
    }
}

extension OktaContracts.API.AttackProtection.Api.V1.UserLockoutSettings {
    public enum Request {}
}

extension OktaContracts.API.AttackProtection.Api.V1.UserLockoutSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("preventBruteForceLockoutFromUnknownDevices")
        public var preventBruteForceLockoutFromUnknownDevices: Bool?

        public init(preventBruteForceLockoutFromUnknownDevices: Bool? = nil) {
            self.preventBruteForceLockoutFromUnknownDevices = preventBruteForceLockoutFromUnknownDevices
        }
    }
}

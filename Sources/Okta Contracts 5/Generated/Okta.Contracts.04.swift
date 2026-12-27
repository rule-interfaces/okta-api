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
    public struct WarningThreshold: WarningThreshold.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.RateLimitWarningThresholdResponse
            func replace(_ request: OktaContracts5.Api.V1.RateLimitSettings.WarningThreshold.Request.Replace) async throws(Okta.Failure) -> Okta.RateLimitWarningThresholdResponse
        }
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.WarningThreshold: HTTP.Interface {}

extension OktaContracts5.Api.V1.RateLimitSettings.WarningThreshold.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/rate-limit-settings/warning-threshold"
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.WarningThreshold.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/rate-limit-settings/warning-threshold"
        HTTP.Body.json(OktaContracts5.Api.V1.RateLimitSettings.WarningThreshold.Request.Replace.self)
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings.WarningThreshold {
    public enum Request {}
}

extension OktaContracts5.Api.V1.RateLimitSettings.WarningThreshold.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("warningThreshold")
        public var warningThreshold: Int64

        public init(warningThreshold: Int64) {
            self.warningThreshold = warningThreshold
        }
    }
}

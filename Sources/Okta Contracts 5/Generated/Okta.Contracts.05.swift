public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts5.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RateLimitSettings: RateLimitSettings.Interface, Sendable {
        public protocol Interface {
            var adminNotifications: OktaContracts5.Api.V1.RateLimitSettings.AdminNotifications { get }
            var perClient: OktaContracts5.Api.V1.RateLimitSettings.PerClient { get }
            var warningThreshold: OktaContracts5.Api.V1.RateLimitSettings.WarningThreshold { get }
        }
    }
}

extension OktaContracts5.Api.V1.RateLimitSettings: HTTP.Interface {}

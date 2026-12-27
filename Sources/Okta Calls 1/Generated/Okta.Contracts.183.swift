import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.RateLimitSettings {
    public struct AdminNotifications: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.RateLimitSettings {
    public var adminNotifications: Okta.Path.Api.V1.RateLimitSettings.AdminNotifications { .init(contract: contract) }
}

extension Okta.Path.Api.V1.RateLimitSettings.AdminNotifications {
    public func get() async throws(Okta.Failure) -> Okta.RateLimitAdminNotifications { try await self.contract.api.v1.rateLimitSettings.adminNotifications.get() }

    public func replace(notificationsEnabled: Bool) async throws(Okta.Failure) -> Okta.RateLimitAdminNotifications {
        try await self.contract.api.v1.rateLimitSettings.adminNotifications.replace(
            OktaContracts5.Api.V1.RateLimitSettings.AdminNotifications.Request.Replace(notificationsEnabled: notificationsEnabled)
        )
    }
}

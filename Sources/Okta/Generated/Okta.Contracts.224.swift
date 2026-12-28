public import Okta_Calls_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.AttackProtection.Api.V1 {
    public struct UserLockoutSettings: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.AttackProtection.Api.V1 {
    public var userLockoutSettings: Okta.Path.AttackProtection.Api.V1.UserLockoutSettings { .init(contract: contract) }
}

extension Okta.Path.AttackProtection.Api.V1.UserLockoutSettings {
    public func get() async throws(Okta.Failure) -> Okta.UserLockoutSettings { try await self.contract.attackProtection.api.v1.userLockoutSettings.get() }

    public func replace(preventBruteForceLockoutFromUnknownDevices: Bool? = nil) async throws(Okta.Failure) -> Okta.UserLockoutSettings {
        try await self.contract.attackProtection.api.v1.userLockoutSettings.replace(
            OktaContracts.API.AttackProtection.Api.V1.UserLockoutSettings.Request.Replace(preventBruteForceLockoutFromUnknownDevices: preventBruteForceLockoutFromUnknownDevices)
        )
    }
}

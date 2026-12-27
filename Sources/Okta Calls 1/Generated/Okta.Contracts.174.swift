import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.Org.Settings {
    public struct AutoAssignAdminAppSetting: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Settings {
    public var autoAssignAdminAppSetting: Okta.Path.Api.V1.Org.Settings.AutoAssignAdminAppSetting { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Settings.AutoAssignAdminAppSetting {
    public func get() async throws(Okta.Failure) -> Okta.AutoAssignAdminAppSetting { try await self.contract.api.v1.org.settings.autoAssignAdminAppSetting.get() }

    public func create(autoAssignAdminAppSetting: Bool? = nil) async throws(Okta.Failure) -> Okta.AutoAssignAdminAppSetting {
        try await self.contract.api.v1.org.settings.autoAssignAdminAppSetting.create(
            OktaContracts4.Api.V1.Org.Settings.AutoAssignAdminAppSetting.Request.Create(autoAssignAdminAppSetting: autoAssignAdminAppSetting)
        )
    }
}

import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.Org.Settings {
    public struct ClientPrivilegesSetting: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Settings {
    public var clientPrivilegesSetting: Okta.Path.Api.V1.Org.Settings.ClientPrivilegesSetting { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Settings.ClientPrivilegesSetting {
    public func get() async throws(Okta.Failure) -> Okta.ClientPrivilegesSetting { try await self.contract.api.v1.org.settings.clientPrivilegesSetting.get() }

    public func replace(clientPrivilegesSetting: Bool? = nil) async throws(Okta.Failure) -> Okta.ClientPrivilegesSetting {
        try await self.contract.api.v1.org.settings.clientPrivilegesSetting.replace(
            OktaContracts4.Api.V1.Org.Settings.ClientPrivilegesSetting.Request.Replace(clientPrivilegesSetting: clientPrivilegesSetting)
        )
    }
}

import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.Org.OrgSettings {
    public struct ThirdPartyAdminSetting: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.OrgSettings {
    public var thirdPartyAdminSetting: Okta.Path.Api.V1.Org.OrgSettings.ThirdPartyAdminSetting { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.OrgSettings.ThirdPartyAdminSetting {
    public func get() async throws(Okta.Failure) -> Okta.ThirdPartyAdminSetting { try await self.contract.api.v1.org.orgSettings.thirdPartyAdminSetting.get() }

    public func create(thirdPartyAdmin: Bool? = nil) async throws(Okta.Failure) -> Okta.ThirdPartyAdminSetting {
        try await self.contract.api.v1.org.orgSettings.thirdPartyAdminSetting.create(OktaContracts4.Api.V1.Org.OrgSettings.ThirdPartyAdminSetting.Request.Create(thirdPartyAdmin: thirdPartyAdmin))
    }
}

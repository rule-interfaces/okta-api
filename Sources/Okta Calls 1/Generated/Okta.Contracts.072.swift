public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct DevicePostureChecks: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var devicePostureChecks: Okta.Path.Api.V1.DevicePostureChecks { .init(contract: contract) }
}

extension Okta.Path.Api.V1.DevicePostureChecks {
    public func list() async throws(Okta.Failure) -> [Okta.DevicePostureCheck] { try await self.contract.api.v1.devicePostureChecks.list() }

    public func create(
        createdBy: String? = nil,
        createdDate: String? = nil,
        description: String? = nil,
        id: String? = nil,
        lastUpdate: String? = nil,
        lastUpdatedBy: String? = nil,
        mappingType: OktaContracts2.Api.V1.DevicePostureChecks.Request.Create.MappingType? = nil,
        name: String? = nil,
        platform: OktaContracts2.Api.V1.DevicePostureChecks.Request.Create.Platform? = nil,
        query: String? = nil,
        remediationSettings: Okta.DevicePostureChecksRemediationSettings? = nil,
        type: OktaContracts2.Api.V1.DevicePostureChecks.Request.Create.TypeValue? = nil,
        variableName: String? = nil,
        links: Okta.LinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.DevicePostureCheck {
        try await self.contract.api.v1.devicePostureChecks.create(
            OktaContracts2.Api.V1.DevicePostureChecks.Request.Create(
                createdBy: createdBy,
                createdDate: createdDate,
                description: description,
                id: id,
                lastUpdate: lastUpdate,
                lastUpdatedBy: lastUpdatedBy,
                mappingType: mappingType,
                name: name,
                platform: platform,
                query: query,
                remediationSettings: remediationSettings,
                type: type,
                variableName: variableName,
                links: links
            )
        )
    }
}

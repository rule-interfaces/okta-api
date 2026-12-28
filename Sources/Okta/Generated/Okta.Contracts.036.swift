public import Okta_Calls_1
public import Okta_Contracts_2
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct DevicePostureChecksStep: Sendable {
        package let contract: OktaContracts.API
        package let postureCheckId: String
    }
}

extension Okta.Path.Api.V1 {
    public func devicePostureChecks(_ postureCheckId: String) -> Okta.Path.Api.V1.DevicePostureChecksStep { .init(contract: contract, postureCheckId: postureCheckId) }
}

extension Okta.Path.Api.V1.DevicePostureChecksStep {
    public func get() async throws(Okta.Failure) -> Okta.DevicePostureCheck { try await self.contract.api.v1.devicePostureChecks.get(postureCheckId: self.postureCheckId) }

    public func replace(
        createdBy: String? = nil,
        createdDate: String? = nil,
        description: String? = nil,
        id: String? = nil,
        lastUpdate: String? = nil,
        lastUpdatedBy: String? = nil,
        mappingType: OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace.MappingType? = nil,
        name: String? = nil,
        platform: OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace.Platform? = nil,
        query: String? = nil,
        remediationSettings: Okta.DevicePostureChecksRemediationSettings? = nil,
        type: OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace.TypeValue? = nil,
        variableName: String? = nil,
        links: Okta.LinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.DevicePostureCheck {
        try await self.contract.api.v1.devicePostureChecks.replace(
            postureCheckId: self.postureCheckId,
            OktaContracts2.Api.V1.DevicePostureChecks.Request.Replace(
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

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.devicePostureChecks.delete(postureCheckId: self.postureCheckId) }
}

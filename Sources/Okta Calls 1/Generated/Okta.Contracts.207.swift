public import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.AgentPoolsStep.Updates {
    public struct Settings: Sendable {
        package let contract: OktaContracts.API
        package let poolId: String
    }
}

extension Okta.Path.Api.V1.AgentPoolsStep.Updates {
    public var settings: Okta.Path.Api.V1.AgentPoolsStep.Updates.Settings { .init(contract: contract, poolId: poolId) }
}

extension Okta.Path.Api.V1.AgentPoolsStep.Updates.Settings {
    public func get() async throws(Okta.Failure) -> Okta.AgentPoolUpdateSettingResponse { try await self.contract.api.v1.agentPools.updates.settings.get(poolId: self.poolId) }

    public func create(
        agentType: OktaContracts1.Api.V1.AgentPools.Updates.Settings.Request.Create.AgentType,
        continueOnError: Bool? = nil,
        latestVersion: String? = nil,
        minimalSupportedVersion: String? = nil,
        poolId: String? = nil,
        poolName: String? = nil,
        releaseChannel: OktaContracts1.Api.V1.AgentPools.Updates.Settings.Request.Create.ReleaseChannel? = nil
    ) async throws(Okta.Failure) -> Okta.AgentPoolUpdateSettingResponse {
        try await self.contract.api.v1.agentPools.updates.settings.create(
            poolId: self.poolId,
            OktaContracts1.Api.V1.AgentPools.Updates.Settings.Request.Create(
                agentType: agentType,
                continueOnError: continueOnError,
                latestVersion: latestVersion,
                minimalSupportedVersion: minimalSupportedVersion,
                poolId: poolId,
                poolName: poolName,
                releaseChannel: releaseChannel
            )
        )
    }
}

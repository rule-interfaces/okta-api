public import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.AgentPoolsStep {
    public struct UpdatesStep: Sendable {
        package let contract: OktaContracts.API
        package let poolId: String
        package let updateId: String
    }
}

extension Okta.Path.Api.V1.AgentPoolsStep {
    public func updates(_ updateId: String) -> Okta.Path.Api.V1.AgentPoolsStep.UpdatesStep { .init(contract: contract, poolId: poolId, updateId: updateId) }
}

extension Okta.Path.Api.V1.AgentPoolsStep.UpdatesStep {
    public func get() async throws(Okta.Failure) -> Okta.AgentPoolUpdate { try await self.contract.api.v1.agentPools.updates.get(poolId: self.poolId, updateId: self.updateId) }

    public func update(
        agents: [Okta.Agent]? = nil,
        agentType: OktaContracts1.Api.V1.AgentPools.Updates.Request.Update.AgentType? = nil,
        enabled: Bool? = nil,
        id: String? = nil,
        name: String? = nil,
        notifyAdmin: Bool? = nil,
        reason: String? = nil,
        schedule: Okta.AutoUpdateSchedule? = nil,
        sortOrder: Int64? = nil,
        status: OktaContracts1.Api.V1.AgentPools.Updates.Request.Update.Status? = nil,
        targetVersion: String? = nil,
        links: Okta.LinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.AgentPoolUpdate {
        try await self.contract.api.v1.agentPools.updates.update(
            poolId: self.poolId,
            updateId: self.updateId,
            OktaContracts1.Api.V1.AgentPools.Updates.Request.Update(
                agents: agents,
                agentType: agentType,
                enabled: enabled,
                id: id,
                name: name,
                notifyAdmin: notifyAdmin,
                reason: reason,
                schedule: schedule,
                sortOrder: sortOrder,
                status: status,
                targetVersion: targetVersion,
                links: links
            )
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.agentPools.updates.delete(poolId: self.poolId, updateId: self.updateId) }

    public func activate() async throws(Okta.Failure) -> Okta.AgentPoolUpdate { try await self.contract.api.v1.agentPools.updates.activate(poolId: self.poolId, updateId: self.updateId) }

    public func deactivate() async throws(Okta.Failure) -> Okta.AgentPoolUpdate { try await self.contract.api.v1.agentPools.updates.deactivate(poolId: self.poolId, updateId: self.updateId) }

    public func pause() async throws(Okta.Failure) -> Okta.AgentPoolUpdate { try await self.contract.api.v1.agentPools.updates.pause(poolId: self.poolId, updateId: self.updateId) }

    public func resume() async throws(Okta.Failure) -> Okta.AgentPoolUpdate { try await self.contract.api.v1.agentPools.updates.resume(poolId: self.poolId, updateId: self.updateId) }

    public func retry() async throws(Okta.Failure) -> Okta.AgentPoolUpdate { try await self.contract.api.v1.agentPools.updates.retry(poolId: self.poolId, updateId: self.updateId) }

    public func stop() async throws(Okta.Failure) -> Okta.AgentPoolUpdate { try await self.contract.api.v1.agentPools.updates.stop(poolId: self.poolId, updateId: self.updateId) }
}

public import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.AgentPoolsStep {
    public struct Updates: Sendable {
        package let contract: OktaContracts.API
        package let poolId: String
    }
}

extension Okta.Path.Api.V1.AgentPoolsStep {
    public var updates: Okta.Path.Api.V1.AgentPoolsStep.Updates { .init(contract: contract, poolId: poolId) }
}

extension Okta.Path.Api.V1.AgentPoolsStep.Updates {
    public func list(scheduled: Bool? = nil) async throws(Okta.Failure) -> [Okta.AgentPoolUpdate] {
        try await self.contract.api.v1.agentPools.updates.list(poolId: self.poolId, OktaContracts1.Api.V1.AgentPools.Updates.Request.ListQuery(scheduled: scheduled))
    }

    public func create(
        agents: [Okta.Agent]? = nil,
        agentType: OktaContracts1.Api.V1.AgentPools.Updates.Request.Create.AgentType? = nil,
        enabled: Bool? = nil,
        id: String? = nil,
        name: String? = nil,
        notifyAdmin: Bool? = nil,
        reason: String? = nil,
        schedule: Okta.AutoUpdateSchedule? = nil,
        sortOrder: Int64? = nil,
        status: OktaContracts1.Api.V1.AgentPools.Updates.Request.Create.Status? = nil,
        targetVersion: String? = nil,
        links: Okta.LinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.AgentPoolUpdate {
        try await self.contract.api.v1.agentPools.updates.create(
            poolId: self.poolId,
            OktaContracts1.Api.V1.AgentPools.Updates.Request.Create(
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
}

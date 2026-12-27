public import Okta_Contracts_1
public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct AgentPools: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var agentPools: Okta.Path.Api.V1.AgentPools { .init(contract: contract) }
}

extension Okta.Path.Api.V1.AgentPools {
    public func list(
        limitPerPoolType: Int64? = nil,
        poolType: OktaContracts1.Api.V1.AgentPools.Request.ListQuery.PoolType? = nil,
        after: String? = nil
    ) async throws(Okta.Failure) -> [Okta.AgentPool] {
        try await self.contract.api.v1.agentPools.list(OktaContracts1.Api.V1.AgentPools.Request.ListQuery(limitPerPoolType: limitPerPoolType, poolType: poolType, after: after))
    }
}

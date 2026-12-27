public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct AgentPoolsStep: Sendable {
        package let contract: OktaContracts.API
        package let poolId: String
    }
}

extension Okta.Path.Api.V1 {
    public func agentPools(_ poolId: String) -> Okta.Path.Api.V1.AgentPoolsStep { .init(contract: contract, poolId: poolId) }
}

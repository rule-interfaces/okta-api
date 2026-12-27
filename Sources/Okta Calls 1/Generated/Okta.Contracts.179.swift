public import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Policies {
    public struct Simulate: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Policies {
    public var simulate: Okta.Path.Api.V1.Policies.Simulate { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Policies.Simulate {
    public func callAsFunction(
        _ query: OktaContracts4.Api.V1.Policies.Simulate.RequestValues.CallAsFunctionQuery,
        _ request: [Okta.SimulatePolicyBody]
    ) async throws(Okta.Failure) -> [Okta.SimulatePolicyEvaluations] {
        try await self.contract.api.v1.policies.simulate(query, request)
    }
}
